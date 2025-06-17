From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 09:51:11 +0000
Message-ID: <388463.rc2151839750@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2151839750
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -380,10 +503,18 @@ in
>  
>      mailLocation = mkOption {
>        type = types.str;
> -      default = "maildir:/var/spool/mail/%u"; # Same as inbox, as postfix
> +      default =
> +        if (versionAtLeast cfg.package.version "2.4") then

Minor nit: parens not needed:

```suggestion
        if versionAtLeast cfg.package.version "2.4" then
```
