From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "nixos/dovecot: improve and harden systemd unit"
Date: Sun, 06 Jul 2025 12:42:28 +0000
Message-ID: <422829.rc2188239586@nixpkgs.nixlore.dev>
In-Reply-To: <422829.rc2188079839@nixpkgs.nixlore.dev>
References: <422829@nixpkgs.nixlore.dev> <422829.rc2188079839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422829#discussion_r2188239586
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -692,23 +692,69 @@ in
>  
>      environment.etc."dovecot/dovecot.conf".source = cfg.configFile;
>  
> -    systemd.services.dovecot2 = {
> +    systemd.services.dovecot = {

Added an assertion when `config.systemd.services.dovecot2` is set.
