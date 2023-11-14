From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libsForQt5:_fix_using_`pkgsCross.aarch64-multip?= =?utf-8?q?latform.pkgsBuildTarge=E2=80=A6?=
Date: Tue, 14 Nov 2023 18:32:46 +0000
Message-ID: <267323.c1810898142@nixpkgs.nixlore.dev>
In-Reply-To: <267323@nixpkgs.nixlore.dev>
References: <267323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267323#issuecomment-1810898142
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`  passthru = { inherit wrapQtAppsHook qtbase; };` in goldendict

the attributes have __spliced but they're one step too early in the sliding window (something lke that)

```
nix-repl> pkgsCross.aarch64-multiplatform.goldendict.wrapQtAppsHook.__spliced.hostTarget.stdenv.hostPlatform.system
"x86_64-linux"

nix-repl> pkgsCross.aarch64-multiplatform.goldendict.wrapQtAppsHook.__spliced.hostTarget.stdenv.targetPlatform.system
"aarch64-linux"
```

Those both should be aarch64-linux

with `  passthru = { inherit (__splicedPackages.qt5) wrapQtAppsHook qtbase; };` they're both aarch64-linux
