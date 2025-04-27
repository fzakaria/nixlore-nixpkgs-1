From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: refactor; 0.25.1 -> 0.27.2; nixos/stash: init
Date: Sun, 27 Apr 2025 08:48:08 +0000
Message-ID: <323231.rc2062566228@nixpkgs.nixlore.dev>
In-Reply-To: <323231.patch.8814ab8ab5a0@nixpkgs.nixlore.dev>
References: <323231@nixpkgs.nixlore.dev> <323231.patch.8814ab8ab5a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323231#discussion_r2062566228
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -0,0 +1,585 @@
> [...]
> +      dangerous_allow_public_without_auth = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Learn more at https://docs.stashapp.cc/networking/authentication-required-when-accessing-stash-from-the-internet/";
> +      };
> +      gallery_cover_regex = mkOption {
> +        type = types.str;
> +        default = "(poster|cover|folder|board)\.[^\.]+$";

The default value has a wrong regex. `\.` in a Nix string is just `.`, so it will match on any characters instead of just dot. You want `\\.` instead.
