From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.9.0 -> 8.0.1
Date: Tue, 13 May 2025 20:16:32 +0000
Message-ID: <405753.rc2087563424@nixpkgs.nixlore.dev>
In-Reply-To: <405753.rc2087057750@nixpkgs.nixlore.dev>
References: <405753@nixpkgs.nixlore.dev> <405753.rc2087057750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405753#discussion_r2087563424
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl3/setup-hook.sh b/pkgs/development/python-modules/pysdl3/setup-hook.sh
> @@ -0,0 +1,3 @@
> +export SDL_CHECK_VERSION=0

Just to be sure we are talking about the same thing: this variable disables doing a request to Pypi to check the latest version of *PySDL3*, not the version of the native libraries. I'm not entirely sure if that is something we want? AFAIK r-ryantm *should* be able to pick up updates to PySDL3 automagically.

There is a separate env variable (`SDL_CHECK_BINARY_VERSION`) that controls a check that compares the versions of the native binaries against hardcoded numbers, that one is enabled by default and I've left it that way.

AFAIK SDL3 is now ABI-stable so the binaries being newer than the FFI wrapper should never be a problem? And if the binaries don't get updated but the wrapper does, we get a warning which is indeed useful and easy to fix.
