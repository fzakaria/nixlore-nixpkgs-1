From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qt5.qtwebengine: fix build with clang
Date: Mon, 25 Nov 2024 13:42:18 +0000
Message-ID: <358759.rc1856638542@nixpkgs.nixlore.dev>
In-Reply-To: <358759.patch.24c494a78ea3@nixpkgs.nixlore.dev>
References: <358759@nixpkgs.nixlore.dev> <358759.patch.24c494a78ea3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358759#discussion_r1856638542
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -176,6 +176,15 @@ let
> [...]
> +      # in chromium harfbuzz dependency. This may be removed again if harfbuzz is updated
> +      # to include the upstream fixes: https://github.com/harfbuzz/harfbuzz/commit/d88269c827895b38f99f7cf741fa60210d4d5169
> +      # See https://trac.macports.org/ticket/70850
> +      (fetchpatch {
> +        url = "https://github.com/macports/macports-ports/raw/dd7bc40d8de48c762bf9757ce0a0672840c5d8c2/aqua/qt5/files/patch-qtwebengine_hb-ft.cc_error.diff";
> +        sha256 = "sha256-8/CYjGM5n2eJ6sG+ODTa8fPaxZSDVyKuInpc3IlZuyc=";
> +        extraPrefix = "";
> +      })

Nice! Sorry that was a bit of a marathon; it’s looking good now. Thanks for getting this fixed 💜
