From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 28 Jun 2024 03:25:28 +0000
Message-ID: <272380.rc1658087229@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1428616510@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1428616510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1658087229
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

is there a better way of waiting to make sure the process's successfully started to listen? there's not much message passing possible in bash. I'm thinking of maybe using `ss` to wait for the open port, or using `curl` to check that the proxy works, but both solutions are a little annoying to implement (`ss` has no pid filtering, so it can be slow on machines with lots of open sockets).
