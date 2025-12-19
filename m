From: "azizk" <azizk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyinfra: test_put_file_sudo fails
Date: Fri, 19 Dec 2025 17:53:55 +0000
Message-ID: <418447.c3675991597@nixpkgs.nixlore.dev>
In-Reply-To: <418447@nixpkgs.nixlore.dev>
References: <418447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418447#issuecomment-3675991597
X-GitHub-Login: azizk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucc If you like, you can open a new issue with the new build error.

This is how I install pyinfra `3.4.1` at the moment (using the stable channel and a copy of pyinfra.nix):

```nix
(pkgs.callPackage ./packages/pyinfra.nix {
        inherit (pkgs) lib fetchFromGitHub;
        inherit (pkgs.python312.pkgs)
          buildPythonPackage
          click
          distro
          gevent
          importlib-metadata
          jinja2
          packaging
          paramiko
          pytest-testinfra
          pytestCheckHook
          python-dateutil
          pythonOlder
          pywinrm
          pyyaml
          setuptools
          typeguard
          typing-extensions;
      })
```
