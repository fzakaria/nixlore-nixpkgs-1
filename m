From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 07:12:07 +0000
Message-ID: <305538.rc1597568425@nixpkgs.nixlore.dev>
In-Reply-To: <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597568425
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix
> @@ -0,0 +1,366 @@
> [...]
> +        CYRUS_VERBOSE = mkIf cfg.debug "1";
> +        LISTENQUEUE = "${builtins.toString cfg.listenQueue}";
> +      };
> +      serviceConfig = {
> +        User = cfg.user;
> +        Group = cfg.group;
> +        Type = "simple";
> +        ExecStart = "${cyrus-imapdPkg}/libexec/master -l $LISTENQUEUE -C ${cfg.imapdConfigFile} -M ${cfg.cyrusConfigFile} -p /run/cyrus/master.pid -D";

If `/etc/imapd.conf` is already unconditionally set to the contents of `cfg.imapdConfigFile`, is this really necessary? Same goes for the cyrus config.
