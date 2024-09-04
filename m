From: "RTUnreal" <RTUnreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mailhog: add setSendmail option
Date: Wed, 04 Sep 2024 11:33:06 +0000
Message-ID: <339283.rc1743598958@nixpkgs.nixlore.dev>
In-Reply-To: <339283.rc1743588828@nixpkgs.nixlore.dev>
References: <339283@nixpkgs.nixlore.dev> <339283.rc1743588828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339283#discussion_r1743598958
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

I am not sure if we should do this. But the dynamicuser might be in the way, when using the maildir storage type as it saves to disk with the dynamic user. This was changed by a previous commit. Before that, it used the `services.mailhog.user` option. Should I revert that change that as well?
