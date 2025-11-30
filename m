From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] php85: init at 8.5.1
Date: Sun, 30 Nov 2025 16:52:04 +0000
Message-ID: <422308.rc2574179925@nixpkgs.nixlore.dev>
In-Reply-To: <422308.rc2550050104@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev> <422308.rc2550050104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308#discussion_r2574179925
X-GitHub-Login: Ma27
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

But why does it make a difference which PHP version we use for the extensions? The default of ztsSupport didn't flip AFAICS.

Also, if that's a concern, maybe we should just do `broken = php.ztsSupport`?
