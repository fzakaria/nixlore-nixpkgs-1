From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breakpointHook: several improvements
Date: Mon, 20 Jan 2025 07:50:33 +0000
Message-ID: <375225.rc1921934190@nixpkgs.nixlore.dev>
In-Reply-To: <375225.patch.4a478ad081e5@nixpkgs.nixlore.dev>
References: <375225@nixpkgs.nixlore.dev> <375225.patch.4a478ad081e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375225#discussion_r1921934190
X-GitHub-Login: Mic92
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

Untested, but should work: IPC was missing the other day. UTS/PID should be also fairly safe.

```suggestion
exec nsenter --mount --ipc --uts --pid  --net --target "$pid" "$bashInteractive" -c "
```

After that it's mainly user namespaces that are missing.
