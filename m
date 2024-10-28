From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mailhog: add setSendmail option
Date: Mon, 28 Oct 2024 15:07:18 +0000
Message-ID: <339283.rc1819242133@nixpkgs.nixlore.dev>
In-Reply-To: <339283.patch.5e83e20cb788@nixpkgs.nixlore.dev>
References: <339283@nixpkgs.nixlore.dev> <339283.patch.5e83e20cb788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339283#discussion_r1819242133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailhog.nix b/nixos/modules/services/mail/mailhog.nix
> @@ -69,11 +87,19 @@ in
> [...]
>          Restart = "on-failure";
>          StateDirectory = "mailhog";
>        };
>      };
> +
> +    services.mail.sendmailSetuidWrapper = lib.mkIf cfg.setSendmail {
> +      program = "sendmail";
> +      source = "${lib.getExe mhsendmail}";

```suggestion
      source = lib.getExe mhsendmail;
```
