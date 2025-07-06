From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "nixos/dovecot: improve and harden systemd unit"
Date: Sun, 06 Jul 2025 07:24:13 +0000
Message-ID: <422829.rc2188079839@nixpkgs.nixlore.dev>
In-Reply-To: <422829.patch.fa949a7b1883@nixpkgs.nixlore.dev>
References: <422829@nixpkgs.nixlore.dev> <422829.patch.fa949a7b1883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422829#discussion_r2188079839
X-GitHub-Login: exi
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

Renaming the systemd service also broke my config because i had overrides setup for dovecot2.service.
We should at least include an assertion or something on the old service name to make it fail for people still using it.
