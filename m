From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 09:51:59 +0000
Message-ID: <388463.rc2151841526@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2151841526
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -756,7 +897,14 @@ in
>  
>      environment.systemPackages = [ dovecotPkg ];
>  
> -    warnings = warnAboutExtraConfigCollisions;
> +    warnings =
> +      warnAboutExtraConfigCollisions
> +      ++ (optional (versionOlder cfg.package.version "2.4") ''

```suggestion
      ++ optional (versionOlder cfg.package.version "2.4") ''
```
