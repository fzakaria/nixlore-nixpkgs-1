From: "systemofapwne" <systemofapwne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] uhd: fix python api feature
Date: Tue, 30 Apr 2024 12:31:20 +0000
Message-ID: <307435.c2085205797@nixpkgs.nixlore.dev>
In-Reply-To: <307435@nixpkgs.nixlore.dev>
References: <307435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307435#issuecomment-2085205797
X-GitHub-Login: systemofapwne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I just tested your PR. It builds fine, yet it still fails on installing the python module. I tested everything using this flake here:

```nix
{
  description = "A very basic flake";

  inputs = {
    #nixpkgs.url = "github:systemofapwne/nixpkgs?ref=12f5fb3";  # my hacky PR
    nixpkgs.url = "github:doronbehar/nixpkgs?ref=0c60ffa";      # More elegant PR
  };
  outputs = { self, nixpkgs }:
  let
    pkgs  = import nixpkgs { system = "x86_64-linux"; };
    ps    = pkgs.python3.pkgs;
  in {

    uhd = (ps.toPythonModule (pkgs.uhd.override {
      python3         = pkgs.python3;
      enableUtils     = true;
      enableCApi      = false;
      enablePythonApi = true;
      enableOctoClock = false;
      enableMpmd      = false;
      enableB100      = false;
      enableB200      = false;
      enableUsrp1     = false;
      enableUsrp2     = false;
      enableX300      = true;
      enableN300      = false;
      enableN320      = false;
      enableE300      = false;
      enableE320      = false;
    }));
  
    defaultPackage.x86_64-linux = pkgs.buildEnv {
      name = "sdr-env-2";
      paths = [
        (pkgs.python3.withPackages(ps: [
          ps.numpy
          self.uhd
        ]))
      ];
    };
  };
}
```

I think the reason is, that upstreams Python VENV check still returns true and thus ignores UHD_PYTHON_DIR. My compile log has entries like this:
```uhd> --
uhd> -- Python checking for virtual environment
uhd> -- Python checking for virtual environment - found
uhd> -- Python virtual environment detected -- Ignoring UHD_PYTHON_DIR.

...

uhd> /nix/store/65dnxjhnlyzz0c20jvwjq3snfjvq8hwk-python3-3.11.9-env/lib/python3.11/site-packages/setuptools/_distutils/cmd.py:66: SetuptoolsDeprecationWarning: setup.py install is deprecated.
uhd> !!
uhd>         ********************************************************************************
uhd>         Please avoid running ``setup.py`` directly.
uhd>         Instead, use pypa/build, pypa/installer or other
uhd>         standards-based tools.
uhd>         See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
uhd>         ********************************************************************************
uhd> !!
uhd>   self.initialize_options()
uhd> /nix/store/65dnxjhnlyzz0c20jvwjq3snfjvq8hwk-python3-3.11.9-env/lib/python3.11/site-packages/setuptools/_distutils/cmd.py:66: EasyInstallDeprecationWarning: easy_install command is deprecated.
uhd> !!
uhd>         ********************************************************************************
uhd>         Please avoid running ``setup.py`` and ``easy_install``.
uhd>         Instead, use pypa/build, pypa/installer or other
uhd>         standards-based tools.
uhd>         See https://github.com/pypa/setuptools/issues/917 for details.
uhd>         ********************************************************************************
uhd> !!
uhd>   self.initialize_options()
uhd> Including packages in pyuhd: []
uhd> error: can't create or remove files in install directory
uhd> The following error occurred while trying to add or remove files in the
uhd> installation directory:
uhd>     [Errno 13] Permission denied: '/nix/store/65dnxjhnlyzz0c20jvwjq3snfjvq8hwk-python3-3.11.9-env/lib/python3.11/site-packages/test-easy-install-5239.write-test'
uhd> The installation directory you specified (via --install-dir, --prefix, or
uhd> the distutils default setting) was:
uhd>     /nix/store/65dnxjhnlyzz0c20jvwjq3snfjvq8hwk-python3-3.11.9-env/lib/python3.11/site-packages/
```

Here is my complete compile log: [compile.log](https://github.com/NixOS/nixpkgs/files/15163631/compile.log)
