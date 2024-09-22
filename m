From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modrinth-app: 0.7.1 -> 0.8.2
Date: Sun, 22 Sep 2024 13:07:40 +0000
Message-ID: <336494.rc1770550926@nixpkgs.nixlore.dev>
In-Reply-To: <336494.rc1769672083@nixpkgs.nixlore.dev>
References: <336494@nixpkgs.nixlore.dev> <336494.rc1769672083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336494#discussion_r1770550926
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
> @@ -169,25 +112,20 @@ rustPlatform.buildRustPackage {
> [...]
> -    mainProgram = "modrinth-app";
>      homepage = "https://modrinth.com";
> -    changelog = "https://github.com/modrinth/theseus/releases/tag/v${modrinth-app-unwrapped.version}";
>      license = with lib.licenses; [
>        gpl3Plus
>        unfreeRedistributable
>      ];
>      maintainers = with lib.maintainers; [ getchoo ];

Limiting use of `with` to very small scopes like lists is a generally accepted compromise.
