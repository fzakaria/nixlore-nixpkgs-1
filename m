From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Sun, 10 Aug 2025 11:02:15 +0000
Message-ID: <410912.rc2265231054@nixpkgs.nixlore.dev>
In-Reply-To: <410912.rc2177828294@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev> <410912.rc2177828294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#discussion_r2265231054
X-GitHub-Login: Jappie3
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

are you sure about this? the dovecot documentation gives the following example:

```
# https://doc.dovecot.org/2.4.0/core/summaries/settings.html#mail_home

mail_home = /var/vmail/%{user | domain}/%{user | username}
mail_path = ~/mail
```

~~where `mail_home` is the directory where mail is stored, and `mail_path` specifies the per-user subdirectory of `mail_home`~~

ok hold on did they actually switch the 2 options in that example? because [`mail_path` mentions](https://doc.dovecot.org/2.4.0/core/summaries/settings.html#mail_path):

> Path to a directory where the mail is stored. [Mail User Variables](https://doc.dovecot.org/2.4.0/core/settings/variables.html#mail-user-variables) are commonly used here.

> Usually the mails should be stored in a sub-directory under the home directory, but not the home directory itself (see [Home Directories for Virtual Users](https://doc.dovecot.org/2.4.0/core/config/users/virtual.html#home-directories)).

which makes me think that `mail_path` should indeed be the absolute directory and `mail_home` the per-user directory under `mail_path`...

yeaaaah...

> Home directory is a per-user directory where Dovecot can save user-specific files.

source: https://doc.dovecot.org/2.4.0/core/config/users/virtual.html#home-directories
