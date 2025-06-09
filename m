From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: fix using sendmail
Date: Mon, 09 Jun 2025 10:42:29 +0000
Message-ID: <414965.rc2135494217@nixpkgs.nixlore.dev>
In-Reply-To: <414965.patch.0f54833e69df@nixpkgs.nixlore.dev>
References: <414965@nixpkgs.nixlore.dev> <414965.patch.0f54833e69df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414965#discussion_r2135494217
X-GitHub-Login: alyssais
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

sendmail is implementation-agnostic.  I don't think it makes sense for a module that uses sendmail to enable a specific implementation of it.
