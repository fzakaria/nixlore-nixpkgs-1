From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fuse-t: init at 1.0.42
Date: Thu, 31 Oct 2024 19:07:20 +0000
Message-ID: <348804.rc1825043659@nixpkgs.nixlore.dev>
In-Reply-To: <348804.rc1824999500@nixpkgs.nixlore.dev>
References: <348804@nixpkgs.nixlore.dev> <348804.rc1824999500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348804#discussion_r1825043659
X-GitHub-Login: midchildan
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

I see. So here's the background. macFUSE consists of a kernel extension, preference pane, and the userspace libfuse library. This created a few challenges.

1. Everything except libfuse is unfree which disqualifies it from being the on binary cache
2. Preference panes and kernel extensions can't be installed with Nix
3. libfuse works closely with the kernel extension, so version mismatches could break things

So I took the approach of making users install macFUSE outside of Nix and have packages link to the out-of-store libfuse. To achieve this, the macfuse-stub package creates a stub of libfuse using the actual macFUSE release so that compilers can link to it without it being actually present in /usr/local/lib.

With FUSE-T, problem No. 1 remains. And if we drop the NFS server but build libfuse from source, we'll have problem No. 3 as well. So I think the FUSE-T package should take the same approach to avoid these problems.
