From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Fri, 26 Jul 2024 15:06:52 +0000
Message-ID: <318226.rc1693231958@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689000052@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689000052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1693231958
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

Sorry about the back and forth between the approaches here.

I’m surprised that Messon clears the environment like that. Surely that breaks other Nixpkgs things? I guess for things like `NIX_CFLAGS_COMPILE` it isn’t relevant because that mostly applies to after the CMake generation?

I agree that a separate variable seems nice and that patching Meson is probably preferable if it’s not too tricky. Apart from just programs, do we want the behaviour where `CMAKE_PREFIX_PATH` applies to things like libraries as well, rather than just CMake code? It seems there’s a `CMAKE_MODULE_PATH`, but it doesn’t apply to `*Config.cmake` files for whatever reason.
