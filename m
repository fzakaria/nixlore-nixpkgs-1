From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modular-services: merge process.argv from executable and args
Date: Sun, 13 Jul 2025 21:40:22 +0000
Message-ID: <424881.rc2203531822@nixpkgs.nixlore.dev>
In-Reply-To: <424881.rc2203512601@nixpkgs.nixlore.dev>
References: <424881@nixpkgs.nixlore.dev> <424881.rc2203512601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424881#discussion_r2203531822
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/portable/service.nix b/nixos/modules/system/service/portable/service.nix
> @@ -45,19 +45,15 @@ in
>        visible = "shallow";
>      };
>      process = {
> -      executable = mkOption {
> -        type = program;
> +      argv = lib.mkOption {
> +        type = types.listOf programOrStr;

yea, `programOrStr` is neat but could violate the principle-of-least-suprise.
