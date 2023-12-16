From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 03:41:32 +0000
Message-ID: <272380.rc1428667311@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r1785114769@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r1785114769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428667311
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,154 @@
> [...]
> +    --reject '\.(md5|sha(1|256|512:?):?)$' \
> +    --forget-redirects-from '://(download\.savannah\.gnu\.org|github\.com|packages\.jetbrains\.team|sourceforge\.net:?)/' \
> +    --forget-redirects-to '://(cdn\.jsdelivr\.net|plugins-artifacts\.gradle\.org:?)/' \
> +    --record-text '/maven-metadata\.xml$' >/dev/null 2>/dev/null &
> +  MITM_CACHE_PID="$!"
> +  trap "kill '$MITM_CACHE_PID'" EXIT
> +  sleep 0.5
> +  ps -p "$MITM_CACHE_PID" >/dev/null || (echo "Failed to launch mitm-cache! Port $MITM_CACHE_PORT may be already used. Try setting "'$mitmCachePort' && exit 1)

Please specify a `ps` binary as implementations may differ across platforms.
