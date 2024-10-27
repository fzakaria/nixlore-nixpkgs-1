From: "RTUnreal" <RTUnreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mailhog: add setSendmail option
Date: Sun, 27 Oct 2024 14:25:29 +0000
Message-ID: <339283.rc1818111664@nixpkgs.nixlore.dev>
In-Reply-To: <339283.rc1743588828@nixpkgs.nixlore.dev>
References: <339283@nixpkgs.nixlore.dev> <339283.rc1743588828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339283#discussion_r1818111664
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

This wrapper does not write to FS. It just connecting to the service, sending the mail and exiting. Is there a better user/groups to use or is nobody fine?
