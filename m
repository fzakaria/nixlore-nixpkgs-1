From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mailhog: add setSendmail option
Date: Wed, 04 Sep 2024 12:22:37 +0000
Message-ID: <339283.rc1743681069@nixpkgs.nixlore.dev>
In-Reply-To: <339283.rc1743588828@nixpkgs.nixlore.dev>
References: <339283@nixpkgs.nixlore.dev> <339283.rc1743588828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339283#discussion_r1743681069
X-GitHub-Login: SuperSandro2000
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

When application use local storage to save a bigger amount of data, DynamicUser shouldn't be used anyway.
