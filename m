From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Mon, 09 Feb 2026 07:08:15 +0000
Message-ID: <388463.rc2780969751@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2780969751
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -798,7 +956,14 @@ in
>  
>      environment.systemPackages = [ dovecotPkg ];
>  
> -    warnings = warnAboutExtraConfigCollisions;
> +    warnings =
> +      warnAboutExtraConfigCollisions
> +      ++ optional (versionOlder cfg.package.version "2.4") ''

Maybe we can add a option to suppress this?  Is this necessary in the first place if we already mention 2.4 in release notes?
