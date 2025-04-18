From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 0.47.0 -> 0.48.0
Date: Fri, 18 Apr 2025 22:05:25 +0000
Message-ID: <399817.rc2051172414@nixpkgs.nixlore.dev>
In-Reply-To: <399817.rc2051012719@nixpkgs.nixlore.dev>
References: <399817@nixpkgs.nixlore.dev> <399817.rc2051012719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399817#discussion_r2051172414
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
> @@ -70,7 +69,7 @@ let
>    });
>  
>  in
> -stdenvNoCC.mkDerivation rec {

Sorry, overriding doesn't work even with `rec`, only with `finalAttrs`. Since it didn't work previously this change is fine, but the best would be to use `finalAttrs`. If you don't want to do it here because it's unrelated I'll open a follow-up PR. Here's an example of how someone would override it:

### Example use case

Suppose that you want to use an older version of the frontend (or change anything in the frontend or backend like applying patches, disabling tests...), you could do that with overriding `pocket-id`:
```nix
nixpkgs.overlays = [
  (final: prev: {
    pocket-id = prev.pocket-id.overrideAttrs {
      frontend = prev.pocket-id.frontend.overrideAttrs {
        version = "0.47.0-unstable-2025-04-17";
        src = prev.fetchFromGitHub {
          owner = "pocket-id";
          repo = "pocket-id";
          rev = "0111a58dac0342c5ac2fa25a050e8773810d2b0a";
          hash = "sha256-KqNOu/hi1aZXRMBiaFaryBANKwUkzX5txDXcCEAx0Gs=";
        };
      };
    };
  })
];
```
Full system config with the above overlay
```nix
# save this into flake.nix, git add it then build it:
# `nixos-rebuild build --flake .#default`
{
  inputs.nixpkgs.url = "/home/gep/nixpkgs";

  outputs =
    inputs: with inputs; {
      nixosConfigurations.default = nixpkgs.lib.nixosSystem {
        modules = [
          (
            { ... }:
            {
              # unrealted, this is for getting a nixos system built
              nixpkgs.hostPlatform = "x86_64-linux";
              fileSystems."/".device = "nodev";
              boot.loader.grub.device = "nodev";

              services.pocket-id.enable = true;

              nixpkgs.overlays = [
                (final: prev: {
                  pocket-id = prev.pocket-id.overrideAttrs {
                    frontend = prev.pocket-id.frontend.overrideAttrs {
                      version = "0.47.0-unstable-2025-04-17";
                      src = prev.fetchFromGitHub {
                        owner = "pocket-id";
                        repo = "pocket-id";
                        rev = "0111a58dac0342c5ac2fa25a050e8773810d2b0a";
                        hash = "sha256-KqNOu/hi1aZXRMBiaFaryBANKwUkzX5txDXcCEAx0Gs=";
                      };
                    };
                  };
                })
              ];
            }
          )
        ];
      };
    };
}
```
### Result with or without `rec`

The overlay had no effect when building a system with `services.pocket-id.enable = true`. Even though the overridden frontend got built, it didn't end up in the final package, because there's no reference to the overridden `frontend` or `backend` in the `installPhase`, it is referenced from the `let` expression. Searching for `pocket-id` with `nix-tree` in the built system config shows the 0.48.0 version instead of 0.47.0-unstable-2025-04-17:
![with-without-rec](https://github.com/user-attachments/assets/c886ff84-f289-44a3-aaac-f5057282d111)

### Result with `finalAttrs`

When using the `finalAttrs` pattern, you'd write eg. `finalAttrs.frontend` in the `installPhase`, which will use the final version of `pocket.id.frontend` that is affected by the overlay. With `nix-tree` there's the expected 0.47.0-unstable-2025-04-17 frontend:

![with-finalAttrs](https://github.com/user-attachments/assets/4f5d713a-effc-4e21-85e1-b8c11fa6020f)
