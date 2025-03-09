From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: remove hard coding path to module dir
Date: Sun, 09 Mar 2025 17:08:34 +0000
Message-ID: <387642.rc1986372137@nixpkgs.nixlore.dev>
In-Reply-To: <387642.patch.6f9f9833685a@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev> <387642.patch.6f9f9833685a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642#discussion_r1986372137
X-GitHub-Login: dblsaiko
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

Modules do not belong in /etc, they are not configuration data. Keep them in /lib in the packages.
