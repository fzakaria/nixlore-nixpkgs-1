From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support/php/builders/v2: copy installer-paths to the output
Date: Mon, 20 Jan 2025 13:31:20 +0000
Message-ID: <375311.rc1922409761@nixpkgs.nixlore.dev>
In-Reply-To: <375311.patch.b370e7f14a0b@nixpkgs.nixlore.dev>
References: <375311@nixpkgs.nixlore.dev> <375311.patch.b370e7f14a0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375311#discussion_r1922409761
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

Where is `mapfile` coming from? What if `.extra` or `.extra.installer-paths` does not exists?
