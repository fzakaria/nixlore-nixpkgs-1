From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: MuJoCo Python bindings
Date: Sun, 22 Oct 2023 09:33:05 +0000
Message-ID: <262698.c1774045110@nixpkgs.nixlore.dev>
In-Reply-To: <262698@nixpkgs.nixlore.dev>
References: <262698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262698#issuecomment-1774045110
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not used to packaging Python packages. A simple
```nix
buildPythonPackage rec {
    pname = "mujoco";
    version = "3.0.0";
    pyproject = false;

    src = pkgs.fetchPypi {
      inherit pname version;
      hash = "sha256-2ImKDfm9hCORaH7iou/Lp979VSCugCM/Gqnb/CkTeOw=";
    };
  }
```
fails with 
```
distutils.errors.DistutilsOptionError: No configuration found for dynamic 'entry-points'.
Some dynamic fields need to be specified via `tool.setuptools.dynamic`
others must be specified via the equivalent attribute in `setup.py`.
/nix/store/gv2cl6qvvslz5h15vqd89f1rpvrdg5yc-stdenv-linux/setup: line 1604: pop_var_context: head of shell_variables not a function context
```
during `setuptoolsBuildPhase`.
