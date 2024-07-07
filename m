From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 07 Jul 2024 20:36:30 +0000
Message-ID: <272380.rc1667760024@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r2161918933@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r2161918933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1667760024
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,140 @@
> [...]
> +  keep = [ "MITM_CACHE_HOST" "MITM_CACHE_PORT" "MITM_CACHE_ADDRESS" "MITM_CACHE_CA" "MITM_CACHE_CERT_DIR" ];
> +  gradleScript = writeShellScript "gradle-commands.sh" ''
> +    set -eo pipefail
> +    export http_proxy="$MITM_CACHE_ADDRESS"
> +    export https_proxy="$MITM_CACHE_ADDRESS"
> +    export SSL_CERT_FILE="$MITM_CACHE_CA"
> +    export NIX_SSL_CERT_FILE="$MITM_CACHE_CA"
> +    export GRADLE_USER_HOME="$(${coreutils}/bin/mktemp -d)"

It'd probably be simpler to construct a `PATH` that has coreutils in it. You could also use writeShellApplication to facilitate that.
