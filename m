From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: 0.78.0 -> 0.78.1, fix darwin build
Date: Sun, 03 Nov 2024 10:57:19 +0000
Message-ID: <353204.c2453383680@nixpkgs.nixlore.dev>
In-Reply-To: <353204@nixpkgs.nixlore.dev>
References: <353204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353204#issuecomment-2453383680
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix breaks `x86_64-linux` :
```
vte> Run-time dependency pango found: YES 1.54.0
vte> Run-time dependency libpcre2-8 found: YES 10.44
vte> Run-time dependency threads found: YES
vte> Run-time dependency liblz4 found: YES 1.10.0
vte> Run-time dependency fribidi found: YES 1.0.16
vte> Run-time dependency gnutls found: YES 3.8.6
vte> Run-time dependency gtk+-3.0 found: YES 3.24.43
vte> Run-time dependency icu-uc found: YES 74.2
vte> Run-time dependency libsystemd found: YES 256
vte> Has header "fast_float/fast_float.h" : NO
vte> Did not find CMake 'cmake'
vte> Found CMake: NO
vte> Run-time dependency fast_float found: NO (tried pkgconfig and cmake)
vte> Looking for a fallback subproject for the dependency fast_float
vte>
vte> meson.build:664:19: ERROR: Automatic wrap-based subproject downloading is disabled
vte>
vte> A full log can be found at /build/source/build/meson-logs/meson-log.txt
```
