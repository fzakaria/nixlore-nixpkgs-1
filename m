From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: drop mailerUseSendmail option and use PROTOCOL as an indication instead
Date: Mon, 24 Feb 2025 01:57:51 +0000
Message-ID: <384582.rc1966976986@nixpkgs.nixlore.dev>
In-Reply-To: <384582.patch.0886377f64fb@nixpkgs.nixlore.dev>
References: <384582@nixpkgs.nixlore.dev> <384582.patch.0886377f64fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384582#discussion_r1966976986
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -21,6 +21,9 @@ let
>  
>      ${optionalString (cfg.extraConfig != null) cfg.extraConfig}
>    '';
> +
> +  inherit (cfg.settings) mailer;
> +  useSendmail = (mailer ? ENABLED) && mailer.ENABLED && (mailer ? SENDMAIL_PATH);

```suggestion
  inherit (cfg.settings) mailer;
  useSendmail = mailer.ENABLED or false && mailer.PROTOCOL or null == "sendmail";
```
