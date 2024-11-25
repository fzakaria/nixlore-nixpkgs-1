From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qt5.qtwebengine: fix build with clang
Date: Mon, 25 Nov 2024 09:03:34 +0000
Message-ID: <358759.rc1856179688@nixpkgs.nixlore.dev>
In-Reply-To: <358759.rc1855951684@nixpkgs.nixlore.dev>
References: <358759@nixpkgs.nixlore.dev> <358759.rc1855951684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358759#discussion_r1856179688
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -180,6 +180,17 @@ let
>        ./qtwebengine-darwin-no-platform-check.patch
>        ./qtwebengine-mac-dont-set-dsymutil-path.patch
>        ./qtwebengine-darwin-checks.patch
> +    ] ++ lib.optionals stdenv.cc.isClang [

The benefits are twofold:

1. If a patch only applies on some platforms, then it means that it’s not checked on other platforms. A patch for an obscure platform only applied on that platform inevitably bitrots as the package gets updated without the patch’s applicability checked; Darwin is popular enough for this to be rarer, but it still happens.

2. Patches should be upstreamable whenever possible. Upstream can’t apply a commit depending on what platform the software is being built for; the source code is the source code. In this case, we’re backporting a platform‐unconditional fix from an upstream library into the tree; if the code is wrong, it’s wrong on all platforms. (Any patch that does need to do platform‐specific things should ideally put the conditionals inside the code itself, as that’s what upstream would have to do if they accepted the change.)

The fact that we don’t use this code on Linux due to disabling the vendored libraries means applying the patch is harmless there; the condition essentially amounts to more code to make the patch application more brittle. When the patch can be removed, it will fail to apply, and making it unconditional means that whoever is doing the update – likely a Linux user – will notice that sooner.
