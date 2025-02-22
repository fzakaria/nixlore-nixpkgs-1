From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Refactor setup process
Date: Sat, 22 Feb 2025 21:10:24 +0000
Message-ID: <355087.rc1966602318@nixpkgs.nixlore.dev>
In-Reply-To: <355087.rc1957204505@nixpkgs.nixlore.dev>
References: <355087@nixpkgs.nixlore.dev> <355087.rc1957204505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355087#discussion_r1966602318
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -990,12 +982,9 @@ in {
> [...]
> -        { "acme-fixperms" = userMigrationService; }
> -        // (lib.optionalAttrs (cfg.maxConcurrentRenewals > 0) {"acme-lockfiles" = lockfilePrepareService; })
> +        { acme-setup = setupService; }
>          // renewServices
> -        // (lib.optionalAttrs (cfg.preliminarySelfsigned) ({
> -        "acme-selfsigned-ca" = selfsignCAService;
> -      } // selfsignServices));
> +        // (lib.optionalAttrs cfg.preliminarySelfsigned selfsignServices);

Not sure what I meant either :sweat_smile:  I think I meant to say evaluating. Regardless - thanks for the explanation. Will change it.
