From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cdecl: adopt, migrate to by-name, reformat, modernize, update source, 2.5 -> 2.5-unstable-2024-05-07, add check phase
Date: Wed, 08 May 2024 16:35:36 +0000
Message-ID: <309718.rc1594316426@nixpkgs.nixlore.dev>
In-Reply-To: <309718.patch.11c2265d7e23@nixpkgs.nixlore.dev>
References: <309718@nixpkgs.nixlore.dev> <309718.patch.11c2265d7e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309718#discussion_r1594316426
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdecl/package.nix b/pkgs/by-name/cd/cdecl/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  NIX_CFLAGS_COMPILE = "-DBSD -DUSE_READLINE";
> +  NIX_LDFLAGS = "-lreadline";
> +
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +    "BINDIR=${placeholder "out"}/bin"
> +    "MANDIR=${placeholder "out"}/man1"

```suggestion
    "MANDIR=${placeholder "out"}/share/man/man1"
```

What is CATDIR, by the way?
