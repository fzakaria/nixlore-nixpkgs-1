From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vector: add graceful shutdown limit option
Date: Thu, 05 Jun 2025 19:32:17 +0000
Message-ID: <414311.rc2130019315@nixpkgs.nixlore.dev>
In-Reply-To: <414311.patch.25a40ead28cb@nixpkgs.nixlore.dev>
References: <414311@nixpkgs.nixlore.dev> <414311.patch.25a40ead28cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414311#discussion_r2130019315
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/vector.nix b/nixos/modules/services/logging/vector.nix
> @@ -32,6 +41,13 @@ in
> [...]
>  
>    config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = cfg.gracefulShutdownLimitSecs > 0;
> +        message = "services.vector.gracefulShutdownLimitSecs must have a value greater than 0";
> +      }
> +    ];

```suggestion
```
