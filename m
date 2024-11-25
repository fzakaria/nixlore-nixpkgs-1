From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qt5.qtwebengine: fix build with clang
Date: Mon, 25 Nov 2024 12:35:25 +0000
Message-ID: <358759.rc1856543509@nixpkgs.nixlore.dev>
In-Reply-To: <358759.rc1855951017@nixpkgs.nixlore.dev>
References: <358759@nixpkgs.nixlore.dev> <358759.rc1855951017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358759#discussion_r1856543509
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -180,6 +180,17 @@ let
> [...]
> +      # to include the upstream fixes: https://github.com/harfbuzz/harfbuzz/commit/d88269c827895b38f99f7cf741fa60210d4d5169
> +      # See https://trac.macports.org/ticket/70850
> +      (fetchpatch {
> +          name = "patch-qtwebengine_hb-ft.cc_error.patch";
> +          url = "https://github.com/macports/macports-ports/commit/a9ba31ffe6bdd86b9c13737aa583e7c003f1fb58.patch";
> +          sha256 = "sha256-8e5mi257MEDUrjYn1jb4VjHP8C3EYWXlNkkFTdpD+Oo=";
> +          includes = [ "aqua/qt5/files/patch-qtwebengine_hb-ft.cc_error.diff" ];
> +        })

@emilazy I get the following error:
```console
applying patch /nix/store/3nny5pr2xq6cak6wyivia8ibcj1r29iq-patch-qtwebengine_hb-ft.cc_error.diff
can't find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- src/3rdparty/chromium/third_party/harfbuzz-ng/src/src/hb-ft.cc     2024-09-27 18:46:30
|+++ src/3rdparty/chromium/third_party/harfbuzz-ng/src/src/hb-ft.cc 2024-09-27 18:46:18
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
4 out of 4 hunks ignored
```
