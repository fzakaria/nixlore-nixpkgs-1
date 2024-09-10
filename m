From: "RTUnreal" <RTUnreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mailhog: add setSendmail option
Date: Tue, 10 Sep 2024 07:10:09 +0000
Message-ID: <339283.rc1751383699@nixpkgs.nixlore.dev>
In-Reply-To: <339283.rc1743588828@nixpkgs.nixlore.dev>
References: <339283@nixpkgs.nixlore.dev> <339283.rc1743588828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339283#discussion_r1751383699
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailhog.nix b/nixos/modules/services/mail/mailhog.nix
> @@ -75,5 +80,13 @@ in
> [...]
>        };
>      };
> +
> +    services.mail.sendmailSetuidWrapper = lib.mkIf cfg.setSendmail {
> +      program = "sendmail";
> +      source = "${mhsendmail}/bin/mailhog-sendmail";
> +      # Communication happens through the network
> +      owner = "nobody";

@SuperSandro2000 should I also create a PR to revert the DynamicUser change? Because I believe this is slighlty unrelated to this PR
