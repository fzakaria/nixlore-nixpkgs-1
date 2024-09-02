From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modrinth-app: 0.7.1 -> 0.8.2
Date: Mon, 02 Sep 2024 15:05:29 +0000
Message-ID: <336494.rc1741047183@nixpkgs.nixlore.dev>
In-Reply-To: <336494.patch.9531d73e83fa@nixpkgs.nixlore.dev>
References: <336494@nixpkgs.nixlore.dev> <336494.patch.9531d73e83fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336494#discussion_r1741047183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
> @@ -133,15 +132,15 @@ rustPlatform.buildRustPackage rec {
> [...]
>      license = with lib.licenses; [
>        gpl3Plus
>        unfreeRedistributable
>      ];
>      maintainers = with lib.maintainers; [ getchoo ];
> -    platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +    mainProgram = "modrinth-app";
> +    platforms = with lib; platforms.linux ++ platforms.darwin;

Kinda unrelated to the commit
