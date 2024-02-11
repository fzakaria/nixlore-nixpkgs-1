From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: python3Packages.opencv-contrib-python
Date: Sun, 11 Feb 2024 10:26:46 +0000
Message-ID: <273668.c1937530924@nixpkgs.nixlore.dev>
In-Reply-To: <273668@nixpkgs.nixlore.dev>
References: <273668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273668#issuecomment-1937530924
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Alexnortung In the meantime here is a `flake.nix` that @MayNiklas created to run Fooocus. It works like a charm but builds for quite a while:
```nix
{

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/a5a03b70486cc4d76c6f0dd1e872b4bb0449a781";
  };

  outputs = { self, nixpkgs }:
    let
      supportedSystems = [ "x86_64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
      nixpkgsFor = forAllSystems (system:
        import nixpkgs {
          inherit system; overlays = [ ];
          config = { allowUnfree = true; cudaSupport = true; };
        });
    in
    {

      devShells = forAllSystems (system: {
        default = nixpkgsFor.${system}.callPackage
          ({ mkShell, python3, ... }:
            let
              python-with-packages = python3.withPackages
                (p: with p; [
                  einops
                  gradio
                  numpy
                  opencv4
                  packaging
                  pillow
                  psutil
                  pygit2
                  requests
                  safetensors
                  torch
                  torchsde
                  torchvision
                  transformers
                ]);
            in
            mkShell {
              buildInputs = [ python-with-packages ];
            })
          { };
      });
    };
}
```
