From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Fri, 21 Nov 2025 15:45:24 +0000
Message-ID: <422308.rc2550192987@nixpkgs.nixlore.dev>
In-Reply-To: <422308.rc2550050104@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev> <422308.rc2550050104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#discussion_r2550192987
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -406,6 +447,9 @@ lib.makeScope pkgs.newScope (
>  
>          zstd = callPackage ../development/php-packages/zstd { };
>        }
> +      // lib.optionalAttrs (lib.versionOlder php.version "8.5") {
> +        blackfire = callPackage ../by-name/bl/blackfire/php-probe.nix { };

When it's not in there, it's failing to evaluate because of this line: https://github.com/NixOS/nixpkgs/blob/40651935f333fe58d9a425fab42d9e88e3a051ac/pkgs/by-name/bl/blackfire/php-probe.nix#L13
