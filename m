From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: report actual vhosts name in assertions/warnings
Date: Fri, 01 Nov 2024 15:16:26 +0000
Message-ID: <345913.rc1825942437@nixpkgs.nixlore.dev>
In-Reply-To: <345913.rc1785288769@nixpkgs.nixlore.dev>
References: <345913@nixpkgs.nixlore.dev> <345913.rc1785288769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345913#discussion_r1825942437
X-GitHub-Login: Ma27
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

> shouldn't be forwarded en masse to become definitions for multiple options.

Agreed, that's why I opened #313412 and I even have a half-finished thing in my stash.

That said, this is out-of-scope here, it contains a nice improvement and as long as we don't break existing code here, we're good I'd say.
