From: "frenetic00" <frenetic00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: call to esptool fails because of missing pyserial module so firmware.factory.bin doesn't get created
Date: Thu, 30 Jan 2025 13:52:22 +0000
Message-ID: <370611.c2624576719@nixpkgs.nixlore.dev>
In-Reply-To: <370611@nixpkgs.nixlore.dev>
References: <370611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370611#issuecomment-2624576719
X-GitHub-Login: frenetic00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt
I agree, this is a platformio issue related to the python interpreter that's used within the construction environment.

The version of esptool.py that platformio downloads has the standard `/usr/bin/env python` interpreter directive. esptool.py will [execute](https://github.com/esphome/esphome/blob/dev/esphome/components/esp32/post_build.py.script#L65) with the plain version of python instead of the python-env version. Because PYTHONPATH is missing in this construction environment you won't have access to any python modules.

The [comment](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/development/embedded/platformio/core.nix#L41-L46) on the patches section of platformio-core suggests that the PYTHONPATH environment variable should be restored within the Scons construction environment, but the espressif platform actually [unsets](https://github.com/platformio/platform-espressif32/blob/develop/builder/frameworks/espidf.py#L47-L51) it again.

I tried patching espidf.py using a pre-build script so that PYTHONPATH is available in the construction environment which gives you access to the nix versions of the python modules instead of the ones platformio downloads. The build then fails with this [error](https://community.platformio.org/t/esp32-framework-espidf-4-2-1-linker-script-generation-failed/21958), likely because pyparsing is too new (3.1.4 on Nix 24.11).

It's not the best solution, but my workaround for now is to patch the esp32 post build script to adjust the PATH environment variable so that the python-env version of the interpreter comes first in the search order. This version has the dependencies it needs.

I'm new to nix and how it works with Python so I'm not sure how to universally fix this issue yet, but I hope the information helps.

```
services.esphome = {
  enable = cfg.enable;
  package = pkgs.esphome.overrideAttrs (finalAttrs: prevAttrs: {
    patches = [
      (builtins.toFile "post-build.patch" ''
        --- a/esphome/components/esp32/post_build.py.script
        +++ b/esphome/components/esp32/post_build.py.script
        @@ -2,10 +2,13 @@
         
         # pylint: disable=E0602
         Import("env")  # noqa
        +#print(env.Dump())
         
         import os
         import shutil
         
        +os.environ["PATH"] = os.path.dirname(env.get("PYTHONEXE")) + os.pathsep + os.environ["PATH"]
        +
         if os.environ.get("ESPHOME_USE_SUBPROCESS") is None:
             try:
                 import esptool
        @@ -63,6 +66,7 @@ def esp32_create_combined_bin(source, target, env):
                 esptool.main(cmd)
             else:
                 subprocess.run(["esptool.py", *cmd])
        +        #subprocess.run([env.get("PYTHONEXE"), "/var/lib/esphome/.platformio/packages/tool-esptoolpy/esptool.py", *cmd])
         
         
         def esp32_copy_ota_bin(source, target, env):
      '')
    ];
  });
  address = cfg.address;
  port = 6052;
  usePing = true;
};
```
