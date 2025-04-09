From: "kkharji" <kkharji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu-host-cpu-only-for-vm-tests: stdenv-linux/setup: line 269: cd: build: No such file or directory
Date: Wed, 09 Apr 2025 20:32:37 +0000
Message-ID: <396998.c2790934892@nixpkgs.nixlore.dev>
In-Reply-To: <396998@nixpkgs.nixlore.dev>
References: <396998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396998#issuecomment-2790934892
X-GitHub-Login: kkharji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @alyssais. Thanks for taken the time to look into this.

Here is a quick flake to reporduce:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    utils.url = "github:numtide/flake-utils";
  };
  outputs =
    inputs:
    inputs.utils.lib.eachDefaultSystem (
      system:
      with (import inputs.nixpkgs {
        inherit system;
      }); {
        defaultPackage = qemu_test.tests.qemu-tests;
        devShell = pkgs.mkShell {
          packages = [ qemu_test.tests.qemu-tests ];
        };
      }
    );
}
```
