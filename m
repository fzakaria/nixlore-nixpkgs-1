From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zig: refactor system env substitution
Date: Fri, 24 Jan 2025 15:46:07 +0000
Message-ID: <376427.patch.90cf03cc56b0@nixpkgs.nixlore.dev>
In-Reply-To: <376427@nixpkgs.nixlore.dev>
References: <376427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376427/commits/90cf03cc56b00c7da257f3cfdc88976cadc0f056
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/generic.nix | 23 +++++++++++-----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
index 159ca35a813a..65959289cb6c 100644
--- a/pkgs/development/compilers/zig/generic.nix
+++ b/pkgs/development/compilers/zig/generic.nix
@@ -87,18 +87,17 @@ stdenv.mkDerivation (finalAttrs: {
   # Zig's build looks at /usr/bin/env to find dynamic linking info. This doesn't
   # work in Nix's sandbox. Use env from our coreutils instead.
   postPatch =
-    (
-      if lib.versionAtLeast finalAttrs.version "0.12" then
-        ''
-          substituteInPlace lib/std/zig/system.zig \
-            --replace-fail "/usr/bin/env" "${coreutils}/bin/env"
-        ''
-      else
-        ''
-          substituteInPlace lib/std/zig/system/NativeTargetInfo.zig \
-            --replace-fail "/usr/bin/env" "${coreutils}/bin/env"
-        ''
-    )
+    let
+      zigSystemPath =
+        if lib.versionAtLeast finalAttrs.version "0.12" then
+          "lib/std/zig/system.zig"
+        else
+          "lib/std/zig/system/NativeTargetInfo.zig";
+    in
+    ''
+      substituteInPlace ${zigSystemPath} \
+        --replace-fail "/usr/bin/env" "${lib.getExe' coreutils "env"}"
+    ''
     # Zig tries to access xcrun and xcode-select at the absolute system path to query the macOS SDK
     # location, which does not work in the darwin sandbox.
     # Upstream issue: https://github.com/ziglang/zig/issues/22600
