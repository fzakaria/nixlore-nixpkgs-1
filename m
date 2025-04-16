From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk: pyopenssl >= 24.3.0 not supported
Date: Wed, 16 Apr 2025 07:00:45 +0000
Message-ID: <379291.c2808589038@nixpkgs.nixlore.dev>
In-Reply-To: <379291@nixpkgs.nixlore.dev>
References: <379291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379291#issuecomment-2808589038
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have the same issue also on the latest unstable.

What's the proper way get `google-cloud-sdk` working?

```
{
  description = "Your project";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/master";
    pyOpensslPin.url = "github:nixos/nixpkgs/565478f8ae3fc99a3b6b645bce9b45e52fa60445";
  };

  outputs = { self, nixpkgs, pyOpensslPin }: 
  let
    system = "x86_64-linux";  # adjust to your system
    pkgs = import nixpkgs {
      inherit system;
 
      overlays = [
        (final: prev: {
          python3 = prev.python3.override {
            packageOverrides = self: super: {
              pyopenssl = pyOpensslPin.legacyPackages.${system}.python312Packages.pyopenssl;
            };
          };
        })
      ];
    };

    # Development shell
    devShell = pkgs.mkShell {
      buildInputs = with pkgs; [
        python3
        python3Packages.pip
        python3Packages.setuptools
        python3Packages.wheel
        python3Packages.pyopenssl
        python3Packages.cryptography
        google-cloud-sdk
      ];`
```

```
nix develop

gsutil ls gs://fw-artifacts
module 'OpenSSL.crypto' has no attribute 'sign'
```
