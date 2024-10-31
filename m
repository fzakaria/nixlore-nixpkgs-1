From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fuse-t: init at 1.0.42
Date: Thu, 31 Oct 2024 19:13:53 +0000
Message-ID: <348804.rc1825051288@nixpkgs.nixlore.dev>
In-Reply-To: <348804.rc1824999500@nixpkgs.nixlore.dev>
References: <348804@nixpkgs.nixlore.dev> <348804.rc1824999500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348804#discussion_r1825051288
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuse-t/package.nix b/pkgs/by-name/fu/fuse-t/package.nix
> @@ -0,0 +1,185 @@
> [...]
> +
> +    # Removes a lot of warning spam
> +    # `warning: 'pthread_setugid_np' is deprecated: Use of per-thread security contexts is error-prone and discouraged.`
> +    env.NIX_CFLAGS_COMPILE = "-Wno-deprecated-declarations";
> +
> +    postBuild = ''
> +      mkdir -p lib/pkgconfig
> +      tapi stubify --filetype=tbd-v2 lib/libfuse-t.dylib -o lib/libfuse-t.tbd

In the case of FUSE-T, the location for the NFS server is compiled in a header https://github.com/NixOS/nixpkgs/pull/348804/files#diff-542ad4d614512f9a215eaba4a723df42cc4a1fdc6f1d339f73a35818a50b043e but can be overridden with the environment variable `FUSE_NFSSRV_PATH`

So we could change it from directly pointing to the unfree NFS server to `/run/current-system/sw/bin` and then nix-darwin users can install the unfree NFS server using `environment.systemPackages`

In addition we could create wrappers (living under different attributes, so the downstream packages still get cached) that set `FUSE_NFSSRV_PATH` so that users can still use the packages from Nixpkgs without needing to manually install the unfree NFS server
