From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: Fix build on darwin
Date: Sun, 24 Nov 2024 03:58:16 +0000
Message-ID: <358601.c2495789357@nixpkgs.nixlore.dev>
In-Reply-To: <358601@nixpkgs.nixlore.dev>
References: <358601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358601#issuecomment-2495789357
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While devendoring is nice, but I think it won't fix the build because:

>     * -Wenum-constexpr-conversion: This is a downgradable error in clang 16, but it is planned 
>       to be made into a hard error in a future version of clang. Patches are not available for 
>       the version of v8 used by Chromium in Qt WebEngine, and fixing the code is non-trivial.

Need to figure out why `overrideLibcxx llvmPackages_15.stdenv` does not work.
