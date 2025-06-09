From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gitea: fix using sendmail
Date: Mon, 09 Jun 2025 10:42:24 +0000
Message-ID: <414965.rc2135494118@nixpkgs.nixlore.dev>
In-Reply-To: <414965.patch.0f54833e69df@nixpkgs.nixlore.dev>
References: <414965@nixpkgs.nixlore.dev> <414965.patch.0f54833e69df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414965#discussion_r2135494118
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -388,9 +397,11 @@ in
>              };
>              mailer = {
>                ENABLED = true;
> -              MAILER_TYPE = "sendmail";
> -              FROM = "do-not-reply@example.org";
> -              SENDMAIL_PATH = "''${pkgs.system-sendmail}/bin/sendmail";

This looks like it was already using sendmail? In which case the commit message is quite misleading…
