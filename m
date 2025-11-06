From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linger-users: Fix strict shell checks, fix for mutable users
Date: Thu, 06 Nov 2025 08:48:12 +0000
Message-ID: <363209.rc2498049723@nixpkgs.nixlore.dev>
In-Reply-To: <363209.patch.531d3a9a45e8@nixpkgs.nixlore.dev>
References: <363209@nixpkgs.nixlore.dev> <363209.patch.531d3a9a45e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363209#discussion_r2498049723
X-GitHub-Login: GrimmTheShrimp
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

Was this intended?
`lingeringUsers` is now an unused variable, and the service gets added unconditionally.

If the goal is to support `mutableUsers = true`, then making it unconditional may make sense. Cleaning up the unused code and documenting that decision would be good though.
