From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Wed, 22 Jan 2025 08:35:12 +0000
Message-ID: <294622.rc1924904239@nixpkgs.nixlore.dev>
In-Reply-To: <294622.rc1924842357@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev> <294622.rc1924842357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1924904239
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  installShellFiles,
> +  motif,
> +  openssl,
> +  groff,
> +  xorg,
> +}:
> +
> +gcc13Stdenv.mkDerivation rec {

```c
sunmenu.c: In function 'readSOHOImage':
sunmenu.c:922:17: error: implicit declaration of function 'strptime'; did you mean 'strftime'? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  922 |                 strptime(buf+20, "%d %b %Y %H:%M:%S %Z", &tm);
      |                 ^~~~~~~~
      |                 strftime
```

Do you understand why this error occurs?
sunmenu.c already has `#define _XOPEN_SOURCE`. I tried using `#define _XOPEN_SOURCE 500`, `#define _XOPEN_SOURCE 600`, `#define _XOPEN_SOURCE 700` and `#define _XOPEN_SOURCE 800` instead, but nothing works.
