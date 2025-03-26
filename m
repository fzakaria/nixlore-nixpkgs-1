From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Wed, 26 Mar 2025 13:51:05 +0000
Message-ID: <388463.rc2014197358@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2014197358
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -375,7 +524,14 @@ in
> [...]
> +      apply =
> +        v:
> +        if v != null then
> +          v
> +        else if (versionAtLeast cfg.package.version "2.4") then
> +          pkgs.writeText "dovecot.conf" (toDoveConf cfg.settings)
> +        else
> +          pkgs.writeText "dovecot.conf" dovecotConf;

2.3 should also use the new generator, the actual format hasn't changed. Just make the values this module sets check the version where there's a difference between their syntax.
