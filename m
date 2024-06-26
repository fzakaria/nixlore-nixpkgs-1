From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limesurvey: drop default encryption key and nonce
Date: Wed, 26 Jun 2024 08:26:56 +0000
Message-ID: <322585.rc1654366074@nixpkgs.nixlore.dev>
In-Reply-To: <322585.rc1654365089@nixpkgs.nixlore.dev>
References: <322585@nixpkgs.nixlore.dev> <322585.rc1654365089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322585#discussion_r1654366074
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
> @@ -183,6 +183,12 @@ in
>        { assertion = cfg.database.createLocally -> cfg.database.passwordFile == null;
>          message = "a password cannot be specified if services.limesurvey.database.createLocally is set to true";
>        }
> +      { assertion = cfg.encryptionKey != options.services.limesurvey.encryptionKey.default;

Fixed, thanks!
