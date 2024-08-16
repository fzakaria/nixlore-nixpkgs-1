From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: pass thru pkgs when available
Date: Fri, 16 Aug 2024 14:05:52 +0000
Message-ID: <331873.rc1719893361@nixpkgs.nixlore.dev>
In-Reply-To: <331873.rc1709932019@nixpkgs.nixlore.dev>
References: <331873@nixpkgs.nixlore.dev> <331873.rc1709932019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331873#discussion_r1719893361
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
> @@ -42,7 +42,7 @@ let
>  
>    iso =
>      (import ../lib/eval-config.nix {
> -      inherit system;
> +      inherit system pkgs;
>        modules = [

I guess that could be prevented by passing `system = null;` to `eval-config.nix`, but at that point we're adding too much boilerplate in my opinion. Let's postpone my proposal for when we have a nice and clean entrypoint. (in `nixos/lib/default.nix`?)
