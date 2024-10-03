From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: report actual vhosts name in assertions/warnings
Date: Thu, 03 Oct 2024 12:45:21 +0000
Message-ID: <345913.rc1786161717@nixpkgs.nixlore.dev>
In-Reply-To: <345913.rc1785288769@nixpkgs.nixlore.dev>
References: <345913@nixpkgs.nixlore.dev> <345913.rc1785288769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345913#discussion_r1786161717
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -4,10 +4,28 @@
>  # the user/group to run under.)
>  
>  { config, lib, ... }:
> +let
> +  global-config = config;
> +in
> +{ config, name, ... }:

To clarify, importing into submodules is ok and lets you do interesting things, and it may even look like this, but this isn't the right use case for it, because option values shouldn't be forwarded en masse to become definitions for multiple options.
