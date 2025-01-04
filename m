From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breakpointHook: re-implement using nsenter
Date: Sat, 04 Jan 2025 09:51:51 +0000
Message-ID: <370184.rc1902964712@nixpkgs.nixlore.dev>
In-Reply-To: <370184.patch.d7d59e137cdd@nixpkgs.nixlore.dev>
References: <370184@nixpkgs.nixlore.dev> <370184.patch.d7d59e137cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370184#discussion_r1902964712
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/breakpointHook/attach.sh b/pkgs/by-name/br/breakpointHook/attach.sh
> @@ -0,0 +1,45 @@
> [...]
> +pwd="$(readlink /proc/$pid/cwd)"
> +
> +# enter the namespace of the failed build
> +exec nsenter --mount --net --target "$pid" "$bashInteractive" -c "
> +  set -eu -o pipefail
> +  while IFS= read -r -d \$'\0' line; do
> +    export \"\$line\"
> +  done <&3

This closes fd 3 so we don't leak it into the shell.
```suggestion
  done <&3
  exec 3>&-
```
