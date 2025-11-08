From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linger-users: Fix strict shell checks, fix for mutable users
Date: Sat, 08 Nov 2025 17:41:50 +0000
Message-ID: <363209.rc2507038662@nixpkgs.nixlore.dev>
In-Reply-To: <363209.rc2498049723@nixpkgs.nixlore.dev>
References: <363209@nixpkgs.nixlore.dev> <363209.rc2498049723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363209#discussion_r2507038662
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -893,29 +893,46 @@ in
>          else
>            ""; # keep around for backwards compatibility
>  
> -      systemd.services.linger-users = lib.mkIf ((length lingeringUsers) > 0) {
> +      systemd.services.linger-users = {

Intentional for exactly the reason you suggest, yes, but I'll clean up the variables shortly.
