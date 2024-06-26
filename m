From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limesurvey: drop default encryption key and nonce
Date: Wed, 26 Jun 2024 08:26:18 +0000
Message-ID: <322585.rc1654365089@nixpkgs.nixlore.dev>
In-Reply-To: <322585.patch.daa81ecb2e75@nixpkgs.nixlore.dev>
References: <322585@nixpkgs.nixlore.dev> <322585.patch.daa81ecb2e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322585#discussion_r1654365089
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
> @@ -183,6 +183,12 @@ in
>        { assertion = cfg.database.createLocally -> cfg.database.passwordFile == null;
>          message = "a password cannot be specified if services.limesurvey.database.createLocally is set to true";
>        }
> +      { assertion = cfg.encryptionKey != options.services.limesurvey.encryptionKey.default;

The limesurvey NixOS test (`nixosTests.limesurvey`) is now failing with these errors because it uses the default encryption keys.

```console
Failed assertions:
- You must set `services.limesurvey.encryptionKey` to a 32-byte key different from the default.
- You must set `services.limesurvey.encryptionNonce` to a 24-byte nonce different from the default.
```
