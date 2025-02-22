From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Refactor setup process
Date: Sat, 22 Feb 2025 19:37:09 +0000
Message-ID: <355087.rc1966587693@nixpkgs.nixlore.dev>
In-Reply-To: <355087.rc1957204505@nixpkgs.nixlore.dev>
References: <355087@nixpkgs.nixlore.dev> <355087.rc1957204505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355087#discussion_r1966587693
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

Not sure what you mean by wrapping here, but they're not needed since the function call is evaluated before `//`:
```
nix-repl> { a = 1; } // lib.optionalAttrs true { b = 1; }
{
  a = 1;
  b = 1;
}
```
