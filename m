From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 09:38:36 +0000
Message-ID: <388463.rc2151811833@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2151811833
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -106,107 +109,209 @@ let
> [...]
> -      sendmail_path = /run/wrappers/bin/sendmail
> -      mail_plugin_dir = /run/current-system/sw/lib/dovecot/modules
> -      # defining mail_plugins must be done before the first protocol {} filter because of https://doc.dovecot.org/configuration_manual/config_file/config_file_syntax/#variable-expansion
> -      mail_plugins = $mail_plugins ${concatStringsSep " " cfg.mailPlugins.globally.enable}
> -    ''
> +  dovecotConf =
> +    if (versionAtLeast cfg.package.version "2.4") then
> +      (concatStrings [

FYI: using `()` within `if then else` isn't needed. You _generally_ only need parenthesis to group function arguments and list elements.

```suggestion
    if versionAtLeast cfg.package.version "2.4" then
      concatStrings [
```

E.g. _within_ the list passed to `concatStrings` you _do_ need to use parentheses.

No need to change if this is your preferred code style, just thought I'd clarify that they're unnecessary in this case.
