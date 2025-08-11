From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turborepo-remote-cache: init at 2.7.0
Date: Mon, 11 Aug 2025 20:08:02 +0000
Message-ID: <423686.rc2267900627@nixpkgs.nixlore.dev>
In-Reply-To: <423686.rc2252556148@nixpkgs.nixlore.dev>
References: <423686@nixpkgs.nixlore.dev> <423686.rc2252556148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423686#discussion_r2267900627
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turborepo-remote-cache/package.nix b/pkgs/by-name/tu/turborepo-remote-cache/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    mv dist $out/dist
> +    mv node_modules $out/node_modules
> +    cp package.json $out
> +    # Create wrapper script
> +    makeWrapper ${nodejs-slim_22}/bin/node $out/bin/turborepo-remote-cache \
> +      --add-flags "$out/dist/index.js" \
> +      --set NODE_PATH "$out/node_modules"
> +    runHook postInstall

> I still don’t see why the extra nesting is needed here. In Nix builds, $out is already a unique, hash-isolated store path (e.g., /nix/store/<hash>-turborepo-remote-cache-1.0). There’s no risk of file collisions between separate derivations — each package has its own $out.

This is true, there is no collision with this part.

> The only potential collision point across packages is if they both expose a binary with the same name in $out/bin, which isn’t affected by whether other files are placed directly under $out or nested in a subdirectory.

Once I was also thinking that only binaries in `$out/bin`, maybe libraries in `$out/lib` can cause collisions (eg. `pkgs.jdk17` and `pkgs.jdk21`). However I had this problem with similarly "not so important" files, with `$out/LICENSE`: https://github.com/nixos/nixpkgs/issues/254265

> Could you clarify the specific scenario where nesting under $out/lib/turborepo-remote-cache would prevent a collision that the store isolation doesn’t already handle?

For example with [vencord](https://github.com/NixOS/nixpkgs/blob/641d909c4a7538f1539da9240dedb1755c907e40/pkgs/by-name/ve/vencord/package.nix#L56), if you're more curious about how this issue looks, you can try it:
```nix
# save this into flake.nix, git add it then build it:
# `nixos-rebuild build --flake .#default`
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs?ref=pull/423686/merge";
  inputs.home-manager = {
    url = "github:nix-community/home-manager";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    inputs: with inputs; {
      nixosConfigurations.default = nixpkgs.lib.nixosSystem {
        modules = [
          (
            { pkgs, ... }:
            {
              # unrealted, this is for getting a nixos system built
              nixpkgs.hostPlatform = "x86_64-linux";
              fileSystems."/".device = "nodev";
              boot.loader.grub.device = "nodev";

              system.stateVersion = "24.05";
              home-manager.users.testuser.home.stateVersion = "24.05";
              imports = [
                home-manager.nixosModules.default
              ];

              users.users.testuser.isNormalUser = true;

              home-manager.users.testuser.home.packages = with pkgs; [
                vencord
                (turborepo-remote-cache.overrideAttrs {
                  # the override is unrelated for this comment, its just for fixing the build
                  buildPhase = ''
                    runHook preBuild
                    pnpm build
                    pnpm prune --prod
                    # Clean up broken symlinks left behind by `pnpm prune`
                    # https://github.com/pnpm/pnpm/issues/3645
                    find node_modules -xtype l -delete
                     # Remove non-deterministic files
                    rm node_modules/.modules.yaml
                    # > rm: cannot remove 'node_modules/.pnpm-workspace-state.json': No such file or directory
                    #rm node_modules/.pnpm-workspace-state.json
                    runHook postBuild
                  '';
                })
              ];
            }
          )
        ];
      };
    };
}
```
It will result in this error:
```console
       > pkgs.buildEnv error: two given paths contain a conflicting subpath:
       >   `/nix/store/10mpmd3gmx81rlg5ci2myknhjzm55yjn-turborepo-remote-cache-2.6.1/package.json' and
       >   `/nix/store/ghysb9i6kidx8vlb06vz3gk602f03v6v-vencord-1.12.9/package.json'
```
