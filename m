From: "midnightveil" <midnight@trainwit.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bintools-wrapper: disable hardening for embedded (kernel=none) targets
Date: Sun, 02 Feb 2025 13:56:07 +0000
Message-ID: <378825.patch.68c3282290c4@nixpkgs.nixlore.dev>
In-Reply-To: <378825@nixpkgs.nixlore.dev>
References: <378825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378825/commits/68c3282290c4dfed662d2fdaa112a2b2bab40744
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A very partial fix for [#18995]. This should make the relatively
common case of embedded targets Just Work™, since these systems rarely
are setup in the standard way, and don't like having stack protectors.

This should make these architectures usable as a cross-compiler without
needing crimes in build environments or nix shells.

[#18995]: https://github.com/NixOS/nixpkgs/issues/18995
---
 pkgs/build-support/bintools-wrapper/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index fdf3fcfb284d..2366d62644e2 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -36,7 +36,9 @@
 
 # Note: the hardening flags are part of the bintools-wrapper, rather than
 # the cc-wrapper, because a few of them are handled by the linker.
-, defaultHardeningFlags ? [
+# Note: do not have default hardening flags for embedded (kernel=none)
+# targets, since these tend to fail to build or break assumptions
+, defaultHardeningFlags ? lib.optionals (!stdenvNoCC.targetPlatform.isNone) ([
     "bindnow"
     "format"
     "fortify"
@@ -60,7 +62,7 @@
       #    - static armv7l, where compilation fails.
       (!(targetPlatform.isAarch && targetPlatform.isStatic))
     ])
-  ]) "pie"
+  ]) "pie")
 }:
 
 assert propagateDoc -> bintools ? man;
