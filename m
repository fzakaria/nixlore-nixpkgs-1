From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] build-support/php: set `COMPOSER_ROOT_VERSION` environment variable
Date: Sat, 24 Feb 2024 12:18:13 +0000
Message-ID: <285828.rc1501437199@nixpkgs.nixlore.dev>
In-Reply-To: <285828.rc1501399529@nixpkgs.nixlore.dev>
References: <285828@nixpkgs.nixlore.dev> <285828.rc1501399529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285828#discussion_r1501437199
X-GitHub-Login: drupol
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

I'm starting to think about something. I wonder if it wouldn't be a better idea to introduce a new variable, something like: 'dontComposerInstall' instead of doing an autodetection.
WDYT ?
