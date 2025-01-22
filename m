From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breakpointHook: several improvements
Date: Wed, 22 Jan 2025 13:47:23 +0000
Message-ID: <375225.rc1925351755@nixpkgs.nixlore.dev>
In-Reply-To: <375225.rc1921934190@nixpkgs.nixlore.dev>
References: <375225@nixpkgs.nixlore.dev> <375225.rc1921934190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375225#discussion_r1925351755
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/breakpointHook/attach.sh b/pkgs/by-name/br/breakpointHook/attach.sh
> @@ -35,12 +66,16 @@ debugShell="$(getVar debugShell)"
>  pwd="$(readlink /proc/$pid/cwd)"
>  
>  # enter the namespace of the failed build
> +# bash needs to be executed with --init-file /build/env-vars to include the bash native
> +#   variables like ones declared via `declare -a`.
> +# If another shell is chosen via `debugShell`, it will only have simple env vars avaialable.
>  exec nsenter --mount --net --target "$pid" "$bashInteractive" -c "

applied, tested, works
