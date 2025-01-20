From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support/php/builders/v2: copy installer-paths to the output
Date: Mon, 20 Jan 2025 15:01:45 +0000
Message-ID: <375311.rc1922534605@nixpkgs.nixlore.dev>
In-Reply-To: <375311.rc1922409761@nixpkgs.nixlore.dev>
References: <375311@nixpkgs.nixlore.dev> <375311.rc1922409761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375311#discussion_r1922534605
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
> @@ -96,9 +96,23 @@ composerVendorInstallHook() {
>      mkdir -p $out
> 
>      cp -ar composer.json $(composer config vendor-dir) $out/
> +    mapfile -t installer_paths < <(jq -r '(.extra."installer-paths" // {}) | keys[]' composer.json)

1. fait enough, TIL
2. You could use `try` so that it is consistent with the rest ? (https://github.com/coffeeispower/nixpkgs/blob/08522a1ed6f73bc24ba733d5e3ee27b6ca2e86a3/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh#L63)
