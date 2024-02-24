From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] build-support/php: set `COMPOSER_ROOT_VERSION` environment variable
Date: Sat, 24 Feb 2024 10:52:14 +0000
Message-ID: <285828.rc1501399529@nixpkgs.nixlore.dev>
In-Reply-To: <285828.patch.f43fb4c11083@nixpkgs.nixlore.dev>
References: <285828@nixpkgs.nixlore.dev> <285828.patch.f43fb4c11083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285828#discussion_r1501399529
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/hooks/php-script-utils.bash b/pkgs/build-support/php/hooks/php-script-utils.bash
> @@ -0,0 +1,22 @@
> [...]
> +    fi
> +
> +    set -e
> +}
> +
> +hasRequiredPackages() {
> +    # Detect if the "require" section of composer has any package to download/install
> +    if jq -e 'try( .require | to_entries | map(select(.key | ((startswith("ext-")| not) and (select(. == "php" | not))))) | any )' composer.json ; then

Should we also not consider `lib-*` and `hhvm` since they are also platform requirements and not packages?
