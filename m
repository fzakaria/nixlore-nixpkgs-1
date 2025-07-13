From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gale: 1.7.1 -> 1.8.6, switch to pnpm, add updateScript
Date: Sun, 13 Jul 2025 16:31:51 +0000
Message-ID: <424855.rc2203459130@nixpkgs.nixlore.dev>
In-Reply-To: <424855.patch.12de190b5fc9@nixpkgs.nixlore.dev>
References: <424855@nixpkgs.nixlore.dev> <424855.patch.12de190b5fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424855#discussion_r2203459130
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gale/package.nix b/pkgs/by-name/ga/gale/package.nix
> @@ -61,12 +60,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      description = "Lightweight Thunderstore client";
>      homepage = "https://github.com/Kesomannen/gale";
>      license = lib.licenses.gpl3Only;
>      mainProgram = "gale";
> -    maintainers = with lib.maintainers; [ tomasajt ];
> +    maintainers = with lib.maintainers; [
> +      tomasajt
> +      notohh

Adding an entry to `meta.maintainers` should be a separate commit (as it's unrelated to the update) and placed after `maintainer-list` edit. Every commit within a PR should be working by itself
