From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Mon, 01 Jul 2024 03:28:07 +0000
Message-ID: <272380.rc1660409944@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1660311065@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1660311065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1660409944
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,147 @@
> [...]
> +  trap "kill '$MITM_CACHE_PID'" SIGINT SIGTERM ERR EXIT
> +  export MITM_CACHE_CERT_DIR="$PWD"
> +  export MITM_CACHE_CA="$MITM_CACHE_CERT_DIR/ca.cer"
> +  popd
> +  useBwrap="''${USE_BWRAP:-${toString useBwrap}}"
> +  nixShell="$(${coreutils}/bin/mktemp --suffix=.nix)"
> +  trap "${coreutils}/bin/rm -f '$nixShell'" SIGINT SIGTERM ERR EXIT
> +  echo "${code'}" > "$nixShell"

Thanks, this works, although `pkg` can be clunky to pass to `updateScript`, so I left the `pname` argument. `attrPath` is good to have too, because it's used for update script combinators.
