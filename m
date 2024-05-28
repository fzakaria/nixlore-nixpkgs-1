From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Tue, 28 May 2024 19:51:03 +0000
Message-ID: <303849.rc1617818204@nixpkgs.nixlore.dev>
In-Reply-To: <303849.rc1617815729@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.rc1617815729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1617818204
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/sandbox-shell.nix b/pkgs/os-specific/linux/busybox/sandbox-shell.nix
> @@ -1,9 +1,15 @@
> [...]
>    enableStatic = true;
>    enableMinimal = true;
> +
> +  useMusl =
> +    # GNU hosts use glibc which is difficult to statically link against.
> +    # Prefer musl if the host platform supports it.
> +    stdenv.hostPlatform.isGnu && lib.meta.availableOn stdenv.hostPlatform musl;
> +

Could you comment this in #314845? The first commit is only cherry-picked from there as mentioned in https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2132250784
