From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/userborn: fix setting hostPlatform
Date: Mon, 03 Feb 2025 22:20:07 +0000
Message-ID: <378940.rc1940165682@nixpkgs.nixlore.dev>
In-Reply-To: <378940.patch.713e0478a61d@nixpkgs.nixlore.dev>
References: <378940@nixpkgs.nixlore.dev> <378940.patch.713e0478a61d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378940#discussion_r1940165682
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/userborn-immutable-etc.nix b/nixos/tests/userborn-immutable-etc.nix
> @@ -36,8 +36,8 @@ in
>        specialisation.new-generation = {
>          inheritParentConfig = false;
>          configuration = {
> -          nixpkgs = {
> -            inherit (config.nixpkgs) hostPlatform;
> +          nixpkgs.hostPlatform = {
> +            inherit (pkgs.stdenv.hostPlatform) system;

Why would non-`system` attributes have to be dropped?
This change should not be required of anyone.
