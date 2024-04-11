From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6: 6.6.3 -> 6.7.0
Date: Thu, 11 Apr 2024 06:39:16 +0000
Message-ID: <300933.c2049018576@nixpkgs.nixlore.dev>
In-Reply-To: <300933@nixpkgs.nixlore.dev>
References: <300933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300933#issuecomment-2049018576
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `qt6.qtdeclarative` fails on x86_64-darwin with `error: aligned allocation function of type 'void *(std::size_t, std::align_val_t)' is only available on macOS 10.13 or newer`. I assume that

https://github.com/NixOS/nixpkgs/blob/d6a8dd27eead4832bead7043ba74511d68d2d811/pkgs/development/libraries/qt-6/default.nix#L32-L36

also needs a darwin stdenv defined by `overrideSDK`?
