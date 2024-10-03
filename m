From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: report actual vhosts name in assertions/warnings
Date: Thu, 03 Oct 2024 12:38:03 +0000
Message-ID: <345913.rc1786148172@nixpkgs.nixlore.dev>
In-Reply-To: <345913.rc1785288769@nixpkgs.nixlore.dev>
References: <345913@nixpkgs.nixlore.dev> <345913.rc1785288769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345913#discussion_r1786148172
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

My first thought would be to use `importApply` when calling this, but that barely improves anything; just the error message location.
Nicer improvements would be:
- use deferredModule so that it only needs to be invoked in one place, the main nginx module
- factor out the dependencies on `services.nginx` aka `cfg` into a separate module
  - make that separate module an anonymous module in the main nginx module
  - this file won't need extra paramaters, so it can be a regular module file, imported with `imports = [ ./vhost-options.nix ];` or whatever the path expression is.
