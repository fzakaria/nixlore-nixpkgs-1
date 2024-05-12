From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-imapd: init at 3.8.2
Date: Sun, 12 May 2024 07:10:46 +0000
Message-ID: <305538.rc1597568152@nixpkgs.nixlore.dev>
In-Reply-To: <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
References: <305538@nixpkgs.nixlore.dev> <305538.patch.8d90446d39db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305538#discussion_r1597568152
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/cyrus-imap.nix b/nixos/modules/services/mail/cyrus-imap.nix
> @@ -0,0 +1,366 @@
> [...]
> +        cfg.cyrusConfigFile
> +        cfg.imapdConfigFile
> +      ];
> +
> +      startLimitIntervalSec = 60; # 1 min
> +      environment = {
> +        CYRUS_VERBOSE = mkIf cfg.debug "1";
> +        LISTENQUEUE = "${builtins.toString cfg.listenQueue}";

Unnecessary string interpolation — just `builtins.toString cfg.listenQueue` would be fine
