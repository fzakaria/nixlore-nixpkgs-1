From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] splice.nix: Handle maybe throw sets
Date: Sat, 30 Nov 2024 23:39:59 +0000
Message-ID: <360602.patch.2c81e53dd3e8@nixpkgs.nixlore.dev>
In-Reply-To: <360602@nixpkgs.nixlore.dev>
References: <360602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360602/commits/2c81e53dd3e8788d42ace8057ee1765811d1fd3c
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [mash](https://www.github.com/NixOS/nixpkgs/blob/86fcbea3f26cf17e4d6560ec722f3ca893053a89/pkgs/top-level/splice.nix#L32)
will trigger the throw in `pkgsBuildX` in the [recursive `spliceReal`](https://www.github.com/NixOS/nixpkgs/blob/a4b5e0bb8f309fb1623d8e619c1610df75761c12/pkgs/top-level/splice.nix#L82) of `pkgsi686Linux`.

```
$ nix repl --file . --system aarch64-linux
nix-repl> :p pkgsCross.gnu64.__splicedPackages.pkgsi686Linux.bash.__spliced
{
  hostHost = «derivation /nix/store/0w1mahsn6biqmasm5vg85a9lh5rvyr9j-bash-i686-unknown-linux-gnu-5.2p37.drv»;
  hostTarget = «repeated»;
}
```

Fixes

```sh
$ nix eval --impure --expr '(import ./. { localSystem.system = "aarch64-linux"; crossSystem.system = "x86_64-linux"; config.allowUnfree = true; }).steam'
«error: i686 Linux package set can only be used with the x86 family.»
```

Alternatively `pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix` could change all `pkgsi686Linux` to `pkgsHostTarget.pkgsi686Linux`.
---
 pkgs/top-level/splice.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index 3b600c22f60e..4ec05284e450 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -25,8 +25,21 @@ let
     , pkgsHostHost
     , pkgsHostTarget
     , pkgsTargetTarget
-    }:
+    }@args:
     let
+      tryGetAttrs = value0:
+        let
+          inherit (builtins.tryEval value0) success value;
+        in
+            lib.optionalAttrs success value;
+
+      pkgsBuildBuild = tryGetAttrs args.pkgsBuildBuild;
+      pkgsBuildHost = tryGetAttrs args.pkgsBuildHost;
+      pkgsBuildTarget = tryGetAttrs args.pkgsBuildTarget;
+      pkgsHostHost = tryGetAttrs args.pkgsHostHost;
+      pkgsHostTarget = tryGetAttrs args.pkgsHostTarget;
+      pkgsTargetTarget = tryGetAttrs args.pkgsTargetTarget;
+
       mash =
         # Other pkgs sets
         pkgsBuildBuild // pkgsBuildTarget // pkgsHostHost // pkgsTargetTarget
