From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: improve and harden systemd unit
Date: Tue, 01 Jul 2025 09:43:35 +0000
Message-ID: <418722.rc2177038005@nixpkgs.nixlore.dev>
In-Reply-To: <418722.rc2177001271@nixpkgs.nixlore.dev>
References: <418722@nixpkgs.nixlore.dev> <418722.rc2177001271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418722#discussion_r2177038005
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -693,22 +693,66 @@ in
>      environment.etc."dovecot/dovecot.conf".source = cfg.configFile;
>  
>      systemd.services.dovecot2 = {
> +      aliases = [ "dovecot.service" ];

That’s at least what you said you wanted to do in the PR description too :P

> Renames the systemd unit and adds an alias for the versioned name.
