From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlc: use finalAttrs
Date: Thu, 03 Apr 2025 05:55:13 +0000
Message-ID: <395666.rc2026257790@nixpkgs.nixlore.dev>
In-Reply-To: <395666.patch.f18f6fa1788f@nixpkgs.nixlore.dev>
References: <395666@nixpkgs.nixlore.dev> <395666.patch.f18f6fa1788f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395666#discussion_r2026257790
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlc/package.nix b/pkgs/by-name/sq/sqlc/package.nix
> @@ -44,7 +41,7 @@ buildGoModule {
>    passthru.tests.version = testers.testVersion {
>      package = sqlc;
>      command = "sqlc version";
> -    version = "v${version}";
> +    version = "v${finalAttrs.version}";

Can you please switch to versionCheckHook ? Have a look at Typst for some inspiration
