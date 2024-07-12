From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 12 Jul 2024 13:20:48 +0000
Message-ID: <272380.rc1675897214@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1675768300@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1675768300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1675897214
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/update-deps.nix b/pkgs/development/tools/build-managers/gradle/update-deps.nix
> @@ -0,0 +1,143 @@
> [...]
> +    set -eo pipefail
> +    export http_proxy="$MITM_CACHE_ADDRESS"
> +    export https_proxy="$MITM_CACHE_ADDRESS"
> +    export SSL_CERT_FILE="$MITM_CACHE_CA"
> +    export NIX_SSL_CERT_FILE="$MITM_CACHE_CA"
> +    export GRADLE_USER_HOME="$(${coreutils}/bin/mktemp -d)"
> +    export IN_GRADLE_UPDATE_DEPS=1
> +    trap "${coreutils}/bin/rm -rf '$GRADLE_USER_HOME'" SIGINT SIGTERM ERR EXIT

this is a separate script that doesn't use PATH, I use the full coreutils path here because the derivation code could affect `PATH` in uncontrollable ways
