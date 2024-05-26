From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-sandbox-shell: replace pkgsStatic with useMusl
Date: Sun, 26 May 2024 14:37:19 +0000
Message-ID: <314845.rc1615216153@nixpkgs.nixlore.dev>
In-Reply-To: <314845.rc1615213728@nixpkgs.nixlore.dev>
References: <314845@nixpkgs.nixlore.dev> <314845.rc1615213728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314845#discussion_r1615216153
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/sandbox-shell.nix b/pkgs/os-specific/linux/busybox/sandbox-shell.nix
> @@ -1,9 +1,15 @@
> [...]
>  busybox.override {
>    enableStatic = true;
>    enableMinimal = true;
> +
> +  useMusl =
> +    # GNU hosts use glibc which is difficult to statically link against.
> +    # Prefer musl if the host platform supports it.
> +    stdenv.hostPlatform.isGnu && lib.meta.availableOn stdenv.hostPlatform musl;

Probably not. Though personally I don't mind using `musl` that much because `/bin/sh` is rarely used and it brings the final closure size down as a side benefit.

Imo we don't need to make that decision in this PR.
