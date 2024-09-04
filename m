From: "RTUnreal" <RTUnreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mailhog: add setSendmail option
Date: Wed, 04 Sep 2024 11:28:42 +0000
Message-ID: <339283.rc1743591864@nixpkgs.nixlore.dev>
In-Reply-To: <339283.rc1743589344@nixpkgs.nixlore.dev>
References: <339283@nixpkgs.nixlore.dev> <339283.rc1743589344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339283#discussion_r1743591864
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailhog.nix b/nixos/modules/services/mail/mailhog.nix
> @@ -26,6 +29,8 @@ in
>      services.mailhog = {
>        enable = lib.mkEnableOption "MailHog, web and API based SMTP testing";
>  
> +      setSendmail = lib.mkEnableOption "set the system sendmail to mailhogs's" // {default = true;};

this is also set on by default on other services.

This should be fine, because all mail programs should be mutually exclusive
