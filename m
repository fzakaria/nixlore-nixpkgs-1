From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mailhog: add setSendmail option
Date: Wed, 04 Sep 2024 11:23:18 +0000
Message-ID: <339283.rc1743581161@nixpkgs.nixlore.dev>
In-Reply-To: <339283.patch.5e83e20cb788@nixpkgs.nixlore.dev>
References: <339283@nixpkgs.nixlore.dev> <339283.patch.5e83e20cb788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339283#discussion_r1743581161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailhog.nix b/nixos/modules/services/mail/mailhog.nix
> @@ -13,6 +13,9 @@ let
>      ++ cfg.extraArgs
>    );
>  
> +  mhsendmail = pkgs.writeShellScriptBin "mailhog-sendmail" ''
> +    ${pkgs.mailhog}/bin/MailHog sendmail $@

This should use exec and probably lib.getExe
