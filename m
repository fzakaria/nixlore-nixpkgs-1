From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modular-services: merge process.argv from executable and args
Date: Sun, 13 Jul 2025 20:19:33 +0000
Message-ID: <424881.rc2203512601@nixpkgs.nixlore.dev>
In-Reply-To: <424881.patch.0ad2b32cac6a@nixpkgs.nixlore.dev>
References: <424881@nixpkgs.nixlore.dev> <424881.patch.0ad2b32cac6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424881#discussion_r2203512601
X-GitHub-Login: roberth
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

I don't think I should have used `programOrStr` for anything but the `executable`. It overloads string coercion and that's surprising. (my fault)
