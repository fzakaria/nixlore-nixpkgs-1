From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: update to 50
Date: Sat, 06 Apr 2024 10:07:53 +0000
Message-ID: <300402.rc1554560823@nixpkgs.nixlore.dev>
In-Reply-To: <300402.patch.91899502a0d7@nixpkgs.nixlore.dev>
References: <300402@nixpkgs.nixlore.dev> <300402.patch.91899502a0d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300402#discussion_r1554560823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/default.nix b/pkgs/games/dwarf-fortress/default.nix
> @@ -46,31 +46,28 @@ let
> [...]
>      (dfVersion: {
>        name = versionToName dfVersion;
>        value =
>          let
> -          # I can't believe this syntax works. Spikes of Nix code indeed...
> +          isV50 = lib.versionAtLeast dfVersion "50.0";
> +
> +          dwarf-fortress-unfuck = if isV50 then null else callPackage ./unfuck.nix { inherit dfVersion; };

We should work with lib.optionalAttrs instead of setting this to null.
