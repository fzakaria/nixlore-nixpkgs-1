From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 29 Jun 2024 05:18:12 +0000
Message-ID: <272380.rc1659599055@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1428616510@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1428616510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1659599055
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,154 @@
> [...]
> +    record \
> +    --reject '\.(md5|sha(1|256|512:?):?)$' \
> +    --forget-redirects-from '://(download\.savannah\.gnu\.org|github\.com|packages\.jetbrains\.team|sourceforge\.net:?)/' \
> +    --forget-redirects-to '://(cdn\.jsdelivr\.net|plugins-artifacts\.gradle\.org:?)/' \
> +    --record-text '/maven-metadata\.xml$' >/dev/null 2>/dev/null &
> +  MITM_CACHE_PID="$!"
> +  trap "kill '$MITM_CACHE_PID'" EXIT
> +  sleep 0.5

daemonizing is very annoying when multithreading is involved, so i just used a for loop to check whether the socket is open instead
