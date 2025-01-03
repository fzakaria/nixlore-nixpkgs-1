From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr: 1.7.20 -> 1.8.6
Date: Fri, 03 Jan 2025 02:53:50 +0000
Message-ID: <369304.rc1901432368@nixpkgs.nixlore.dev>
In-Reply-To: <369304.rc1901366995@nixpkgs.nixlore.dev>
References: <369304@nixpkgs.nixlore.dev> <369304.rc1901366995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369304#discussion_r1901432368
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-escpr/package.nix b/pkgs/by-name/ep/epson-escpr/package.nix
> @@ -12,15 +19,27 @@ in stdenv.mkDerivation {
> [...]
> -  patches = [ ./cups-filter-ppd-dirs.patch ];
> +  patches = [
> +    ./cups-filter-ppd-dirs.patch
> +    # DOS Line Endings in /lib directory and UNIX Line endings in /src directory.
> +    # So a separate patch for /lib and /src
> +    ./1.8.6-warnings-lib.patch
> +    ./1.8.6-warnings-src.patch
> +    ./1.8-missing-include.patch

This fails because of different line-endings error in patchPhase
```nix
    (fetchpatch {
        url="https://gitweb.gentoo.org/repo/gentoo.git/plain/net-print/epson-inkjet-printer-escpr/files/epson-inkjet-printer-escpr-1.8-missing-include.patch";
        hash="sha256-L4WhaxPQnJYyqCH00wiKIlFNMmCEXoGe5d7hJ5TMyEI=";
      })
    (fetchpatch {
      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/net-print/epson-inkjet-printer-escpr/files/1.8.6-warnings.patch";
      hash = "sha256-wSY0LZv2b+1kF7TfPolt554g79y2Ce6N/JqgjJyd3Ag=";
    })
```

```
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/x5gfirhz3sl53qf12cx38hp7ymxykjp6-cups-filter-ppd-dirs.patch
patching file configure
applying patch /nix/store/5cmxn3w61k1dk33x672vcpxczc6fkzwi-epson-inkjet-printer-escpr-1.8-missing-include.patch
patching file lib/epson-escpage.h
applying patch /nix/store/v72wz3lbds19xhqjv9gwkh94biliq43b-1.8.6-warnings.patch
patching file lib/epson-escpr-api.h
Hunk #1 FAILED at 111 (different line endings).
1 out of 1 hunk FAILED -- saving rejects to file lib/epson-escpr-api.h.rej
patching file src/filter.c
patching file src/mem.c
patching file src/wrapper.c
```
