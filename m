From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fuse-t: init at 1.0.42
Date: Thu, 31 Oct 2024 18:28:40 +0000
Message-ID: <348804.rc1824999500@nixpkgs.nixlore.dev>
In-Reply-To: <348804.patch.bd7f9aeb1299@nixpkgs.nixlore.dev>
References: <348804@nixpkgs.nixlore.dev> <348804.patch.bd7f9aeb1299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348804#discussion_r1824999500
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

What's the purpose of creating a TBD stub from a source-built package? I'm confused because I recognize TBD stubs as substitutes for actual dylib files, yet the built dylib is included in this package.
