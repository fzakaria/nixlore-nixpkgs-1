From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update archipelago
Date: Mon, 14 Jul 2025 03:56:13 +0000
Message-ID: <424980.rc2203801822@nixpkgs.nixlore.dev>
In-Reply-To: <424980.rc2203786509@nixpkgs.nixlore.dev>
References: <424980@nixpkgs.nixlore.dev> <424980.rc2203786509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424980#discussion_r2203801822
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archipelago/package.nix b/pkgs/by-name/ar/archipelago/package.nix
> @@ -40,7 +40,10 @@ appimageTools.wrapType2 {
>      changelog = "https://github.com/ArchipelagoMW/Archipelago/releases/tag/${version}";
>      license = lib.licenses.mit;
>      mainProgram = "archipelago";
> -    maintainers = with lib.maintainers; [ pyrox0 ];
> +    maintainers = with lib.maintainers; [
> +      pyrox0
> +      iqubic

1. Set this field to its original state (one-line `[ pyrox0 ]`).
2. `git commit --amend --no-edit` to glue it to the update commit (so it only contains new version and hash).
3. Add yourself to `meta.maintainers` and `git commit -m "archipelago: add iqubic as a maintainer"` without amending
