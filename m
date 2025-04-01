From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 01 Apr 2025 23:14:23 +0000
Message-ID: <388463.rc2023791207@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2023791207
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -672,11 +716,15 @@ in
> [...]
> +        ${if (cfg.mailUser != null) then cfg.mailUser else cfg.settings.mail_uid} =
> +          {
> +            description = "Virtual Mail User";
> +            isSystemUser = true;
> +          }
> +          // optionalAttrs (cfg.mailGroup != null || cfg.settings.mail_gid != null) {
> +            group = if (cfg.mailGroup != null) then cfg.mailGroup else cfg.settings.gid;
> +          };

This is a mess. Since there is cfg.createMailUser and cfg.mailUser, the latter should be the source of truth (therefore also remove the mkDefault for these above). If people mkForce these in cfg.settings it's their own problem.

```suggestion
      // optionalAttrs cfg.createMailUser {
        "${cfg.mailUser}" =
          {
            description = "Virtual Mail User";
            isSystemUser = true;
          }
          // optionalAttrs (cfg.mailGroup != null) {
            group = cfg.mailGroup;
          };
```
