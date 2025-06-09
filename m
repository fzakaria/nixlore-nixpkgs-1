From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: fix using sendmail
Date: Mon, 09 Jun 2025 11:08:50 +0000
Message-ID: <414965.rc2135528400@nixpkgs.nixlore.dev>
In-Reply-To: <414965.rc2135494217@nixpkgs.nixlore.dev>
References: <414965@nixpkgs.nixlore.dev> <414965.rc2135494217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414965#discussion_r2135528400
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -947,7 +964,12 @@ in
>        wantedBy = [ "timers.target" ];
>        timerConfig.OnCalendar = cfg.dump.interval;
>      };
> +
> +    services.postfix = mkIf cfg.mailerUseSendmail {
> +      enable = true;
> +    };

This is necessary to get sendmail working correctly on the system.
https://github.com/NixOS/nixpkgs/blob/3e3afe5174c561dee0df6f2c2b2236990146329f/nixos/modules/services/mail/postfix.nix#L773-L780
