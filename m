From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/mailman:_configure_web_frontend_with_post?= =?utf-8?q?fix_when_enablePostfix=E2=80=A6?=
Date: Fri, 09 Aug 2024 12:20:12 +0000
Message-ID: <333295.rc1711363480@nixpkgs.nixlore.dev>
In-Reply-To: <333295.rc1711085030@nixpkgs.nixlore.dev>
References: <333295@nixpkgs.nixlore.dev> <333295.rc1711085030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333295#discussion_r1711363480
X-GitHub-Login: SuperSandro2000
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

Our postfix (https://gitea.c3d2.de/c3d2/nix-config/src/branch/master/hosts/mail/default.nix) with simple-nixos-mailserver and those smtpd_relay_restrictions https://gitlab.com/simple-nixos-mailserver/nixos-mailserver/-/blob/master/mail-server/postfix.nix#L254-256

```nix
        smtpd_relay_restrictions = [
          "permit_mynetworks" "permit_sasl_authenticated" "reject_unauth_destination"
        ];
```

Only accepts relay mails on smtp server port 25. We tried port 587 with sendmail from an internal VM and that didn't work.
