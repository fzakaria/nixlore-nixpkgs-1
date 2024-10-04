From: "tani" <tani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: acl2
Date: Fri, 04 Oct 2024 10:09:42 +0000
Message-ID: <346392.c2393346168@nixpkgs.nixlore.dev>
In-Reply-To: <346392@nixpkgs.nixlore.dev>
References: <346392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346392#issuecomment-2393346168
X-GitHub-Login: tani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is an example of a `basic' target.

```nix
{
  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = inputs:
    inputs.flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = (import (inputs.nixpkgs) {
          inherit system;
          config.allowUnfree = true;
          overlays = [
            (self: super: {
              acl2 = super.acl2.overrideAttrs (old: {
                certifyBooksPhase = ''
                  # Certify the community books
                  pushd $out/share/${old.pname}/books
                  makeFlags="ACL2=$out/share/${old.pname}/saved_acl2"
                  buildFlags="basic"
                  buildPhase

                  # Clean up some stuff to save space
                  find -name '*@useless-runes.lsp' -execdir rm {} +  # saves ~1GB of space
                  find -name '*.cert.out' -execdir gzip {} +         # saves ~400MB of space

                  popd
                '';
              });
            })
          ];
        });
      in {
        devShell = pkgs.mkShell {
          buildInputs = [
            pkgs.acl2
          ];
        };
      }
    );
}
```
