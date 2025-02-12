From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghidra, ghidra-bin: 11.2.1 -> 11.3
Date: Wed, 12 Feb 2025 17:32:50 +0000
Message-ID: <379937.c2654409304@nixpkgs.nixlore.dev>
In-Reply-To: <379937@nixpkgs.nixlore.dev>
References: <379937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379937#issuecomment-2654409304
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not 100% sure how we will get it working in Nixpkgs yet.

agreed, I'll wait for this PR to get merged before attempting anything.

I packaged the original `pyhidra` package pretty easily, so maybe something similar could be done:

```nix
{
  lib,
  python3,
  fetchFromGitHub,
}:

python3.pkgs.buildPythonPackage rec {
  pname = "pyhidra";
  version = "1.3.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "dod-cyber-crime-center";
    repo = "pyhidra";
    rev = version;
    hash = "sha256-8xouU+S7Apy1ySIlvOLPerTApqKy/MNdl9vuBdt+9Vk=";
  };

  patches = [ ./pyhidra.patch ];

  nativeBuildInputs = [
    python3.pkgs.setuptools
    python3.pkgs.wheel
  ];

  propagatedBuildInputs = [
    python3.pkgs.jpype1
  ];

  pythonImportsCheck = [ "pyhidra" ];

  meta = with lib; {
    description = "Pyhidra is a Python library that provides direct access to the Ghidra API within a native CPython interpreter using jpype";
    homepage = "https://github.com/dod-cyber-crime-center/pyhidra";
    changelog = "https://github.com/dod-cyber-crime-center/pyhidra/blob/${src.rev}/CHANGELOG.md";
    license = licenses.mit;
    maintainers = with maintainers; [ evanrichter ];
  };
}
```

the patch was needed in the most recent version where they needed to write to a tmp folder:

```patch
diff --git a/pyhidra/launcher.py b/pyhidra/launcher.py
index 83f63aa..7275bed 100644
--- a/pyhidra/launcher.py
+++ b/pyhidra/launcher.py
@@ -8,6 +8,7 @@ import os
 import platform
 import re
 import shutil
+import stat
 import subprocess
 import sys
 import tempfile
@@ -274,6 +275,8 @@ class PyhidraLauncher:
             else:
                 target = plugindir / "PyScriptProviderNew.java"
                 invalid = plugindir / "PyScriptProviderOld.java"
+            # make the plugin folder writable
+            plugindir.chmod(plugindir.stat().st_mode | stat.S_IWUSR)
             target.rename(target.with_name("PyScriptProvider.java"))
             invalid.unlink()
             return self._install_plugin(outdir, details)
```

the new PyGhidra doesn't seem to do any PyScriptProviderNew/Old.java copying around
