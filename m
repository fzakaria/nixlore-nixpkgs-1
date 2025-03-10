From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: remove hard coding path to module dir
Date: Mon, 10 Mar 2025 04:44:20 +0000
Message-ID: <387642.rc1986595834@nixpkgs.nixlore.dev>
In-Reply-To: <387642.rc1986372137@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev> <387642.rc1986372137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642#discussion_r1986595834
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -209,7 +210,7 @@ let
>  
>    modulesDir = pkgs.symlinkJoin {
>      name = "dovecot-modules";
> -    paths = map (pkg: "${pkg}/lib/dovecot") (
> +    paths = map (pkg: "${pkg}/etc/dovecot/modules") (

Yes, but then where to load all modules from?
