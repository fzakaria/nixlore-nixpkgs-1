From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox-sandbox-shell: replace pkgsStatic with useMusl
Date: Sun, 26 May 2024 14:23:43 +0000
Message-ID: <314845.rc1615213728@nixpkgs.nixlore.dev>
In-Reply-To: <314845.patch.11472f0d1b10@nixpkgs.nixlore.dev>
References: <314845@nixpkgs.nixlore.dev> <314845.patch.11472f0d1b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314845#discussion_r1615213728
X-GitHub-Login: wolfgangwalther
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

One thing I'm not sure I understand, yet, is this:

I tried the following:
```suggestion
  useMusl = false;
```

Then tried to build `busybox-sandbox-shell` on linux. Works fine. The binary is much bigger, because it's linked against glibc.static. But the build succeeds.

There is also #196329 which indicates that nowadays `glibc.static` is just fine.

Is all of this still required in the first place?
