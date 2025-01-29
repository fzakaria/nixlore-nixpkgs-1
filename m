From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Katago not building with tensorrt backend
Date: Wed, 29 Jan 2025 00:46:47 +0000
Message-ID: <356824.c2620351944@nixpkgs.nixlore.dev>
In-Reply-To: <356824@nixpkgs.nixlore.dev>
References: <356824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356824#issuecomment-2620351944
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you check this patch and determine if it works for you?  I have only tested it on my computer and my normal configuration (which is TRT, but it interfaces with hardware, so there might be driver quirks.)

You can test it in the following way without missing around too much with your particular configuration if you use flakes.  Just create a new folder, copy [package.nix](https://github.com/NixOS/nixpkgs/blob/7153dda83d068adbd492c72cd3dc4f0b8656b1ee/pkgs/by-name/ka/katago/package.nix) to this folder and rename it katago.nix, create a file named flake.nix with the following content:

```
{
  inputs = {
    flakeUtils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.11";
  };
  outputs = { self, ... } @ inputs:
    inputs.flakeUtils.lib.eachSystem [ "x86_64-linux" ] (system:
      let
        pkgs = import inputs.nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
        katago = with pkgs; callPackage ./katago.nix {
          backend = "tensorrt";
          enableTrtPlanCache = true;
          enableAVX2 = true;
        };

      in rec {
        devShells = {
          default = with pkgs; mkShell {
            nativeBuildInputs = [
              katago
            ];
          };
        };

        devShell = devShells.default;
      }
    );
}
```

Finally, use `nix develop` to start a shell with katago installed, and then test the binary to make sure it works (you can use `katago testgpuerror -config my_config.cfg -model b28blahblah.bin.gz` as an easy functionality test.)
