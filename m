From: "WheelsForReals" <WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parallel-launcher: init at 8.2.0
Date: Tue, 01 Jul 2025 17:38:51 +0000
Message-ID: <405452.rc2178190606@nixpkgs.nixlore.dev>
In-Reply-To: <405452.rc2177607918@nixpkgs.nixlore.dev>
References: <405452@nixpkgs.nixlore.dev> <405452.rc2177607918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405452#discussion_r2178190606
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parallel-launcher/package.nix b/pkgs/by-name/pa/parallel-launcher/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +  reformatVersion' = lib.replaceStrings [ "." ] [ ", " ];
> +
> +  parallel-n64-core-default = (callPackage ./parallel-n64-next.nix { });
> +
> +  parallel-n64-core' =
> +    if parallel-n64-core == null then parallel-n64-core-default else parallel-n64-core;
> +
> +  retroArchAssetsPath = "${retroarch-assets}/share/retroarch/assets";

The current derivation does expose the core as a passthru attribute for exactly the reason you mentioned. I do agree, though, that certain parts feel a little ugly, like the `parallel-n64-core-default` and `parallel-n64-core'` stuff.

Referencing the core passthru attribute in the derivation args like you suggested does work, but having the derivation args reference the derivation itself seems weird to me. It does make the code a little cleaner, though. I don't feel strongly one way or another if the "circular" reference thing is not a concern.

This is what those changes would look like:
```nix
{
  lib,
  stdenv,
  # ...etc
  parallel-launcher,
  # Allow overrides for the RetroArch core and declarative settings
  parallel-n64-core ? parallel-launcher.passthru.parallel-n64-core,
  extraRetroArchSettings ? { },
}:
# ...parallel-n64-core' usages replaced by parallel-n64-core
stdenv.mkDerivation (finalAttrs: {
  # ...other stuff purposely omitted
  passthru = {
    parallel-n64-core = callPackage ./parallel-n64-next.nix { };
    updateScript = {
      command = ./update.sh;
      supportedFeatures = [ "commit" ];
    };
  };
})
```
