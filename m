From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utf8cpp: 3.2.5 -> 4.0.0
Date: Thu, 26 Oct 2023 17:26:15 +0000
Message-ID: <263195.c1781538937@nixpkgs.nixlore.dev>
In-Reply-To: <263195@nixpkgs.nixlore.dev>
References: <263195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263195#issuecomment-1781538937
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The failure reason is probably because `*.cmake` files are installed into `share/utf8cpp/cmake/utf8cppConfig.cmake` instead of `lib/cmake/utf8cpp/utf8cppConfig.cmake`.

Ah, `share/utf8cpp/cmake` is incorrect because the upstream package is called `utfcpp` and lookup fails.

`transmission` seems to adapt to it as: `pkgs/applications/networking/p2p/transmission/4.nix:    substituteInPlace CMakeLists.txt --replace 'find_package(UtfCpp)' 'find_package(utf8cpp)'`

Let's see if we can rename it to `utfcpp` and remove these adaptations.
