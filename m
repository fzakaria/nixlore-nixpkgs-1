From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/mailman:_configure_web_frontend_with_post?= =?utf-8?q?fix_when_enablePostfix=E2=80=A6?=
Date: Fri, 09 Aug 2024 08:55:50 +0000
Message-ID: <333295.rc1711085030@nixpkgs.nixlore.dev>
In-Reply-To: <333295.patch.8bffd5f04b36@nixpkgs.nixlore.dev>
References: <333295@nixpkgs.nixlore.dev> <333295.patch.8bffd5f04b36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333295#discussion_r1711085030
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -33,6 +33,10 @@ let
>        ENGINE = "haystack.backends.whoosh_backend.WhooshEngine";
>        PATH = "/var/lib/mailman-web/fulltext-index";
>      };
> +  } // lib.optionalAttrs cfg.enablePostfix {
> +    EMAIL_BACKEND = "django.core.mail.backends.smtp.EmailBackend";
> +    EMAIL_HOST = "127.0.0.1";
> +    EMAIL_PORT = 25;

Are you sure that hardcoding port 25 is a good idea here? I could see a case being made for 587 instead.
