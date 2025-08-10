From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Sun, 10 Aug 2025 13:31:30 +0000
Message-ID: <410912.rc2265287242@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2177828294@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2177828294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2265287242
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -625,37 +658,138 @@ in
> [...]
> +          }) (attrsToList cfg.mailPlugins.perProtocol)
> +        )
> +      )
> +      // (
> +        # these options differ quite a bit between 2.3 and 2.4, which is why they were split up here
> +        if versionAtLeast cfg.package.version "2.4" then
> +          {
> +            mail_home = mkDefault "/var/spool/mail/%{user}";

mail_path is where it stores mail, and the default is /var/spool/mail/…. mail_home is where “~” resolves to in the config, the default is the user’s home directory. This is the old default as well, I think.

I’d have to check again but I’m pretty sure I had to change this back myself so it would work with the old default that I used (I think that was related to sieve scripts since I always specified them relative to ~ and suddenly that was no longer the user home)
