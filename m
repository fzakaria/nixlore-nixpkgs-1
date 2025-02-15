From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Refactor setup process
Date: Sat, 15 Feb 2025 22:49:45 +0000
Message-ID: <355087.rc1957204505@nixpkgs.nixlore.dev>
In-Reply-To: <355087.patch.84af416af626@nixpkgs.nixlore.dev>
References: <355087@nixpkgs.nixlore.dev> <355087.patch.84af416af626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355087#discussion_r1957204505
X-GitHub-Login: ThinkChaos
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

Style nit:
```suggestion
        // lib.optionalAttrs cfg.preliminarySelfsigned selfsignServices;
```
(Noticed while looking at the tests PR)
