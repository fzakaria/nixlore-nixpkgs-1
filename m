From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: drop references to gtk2; pinentry-*: build dependent variant with an override instead of choosing the output
Date: Wed, 03 Jan 2024 23:17:16 +0000
Message-ID: <277221.rc1441080609@nixpkgs.nixlore.dev>
In-Reply-To: <277221.rc1440510550@nixpkgs.nixlore.dev>
References: <277221@nixpkgs.nixlore.dev> <277221.rc1440510550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277221#discussion_r1441080609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -66,16 +64,17 @@ in
>      };
>  
>      agent.pinentryFlavor = mkOption {
> -      type = types.nullOr (types.enum pkgs.pinentry.flavors);
> +      # keep in sync with all possible favlors of pinentry
> +      type = types.nullOr (types.enum [ "curses" "tty" "emacs" "gtk2" "gnome3" "qt" ]);

Please open another PR with that new feature. I don't want to expand the scope of this PR even further.
