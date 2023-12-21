From: "someplaceguy" <someplaceguy@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib2geom: disable broken test on all platforms
Date: Thu, 21 Dec 2023 17:42:53 +0000
Message-ID: <275868.patch.727d475f37ea@nixpkgs.nixlore.dev>
In-Reply-To: <275868@nixpkgs.nixlore.dev>
References: <275868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275868/commits/727d475f37eaceb83ac72b6625e28c613194c3b7
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It failed on x86-64 with -march=znver1, but upstream says the test
is broken in general.
---
 .../libraries/lib2geom/default.nix            | 23 +++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/lib2geom/default.nix b/pkgs/development/libraries/lib2geom/default.nix
index e0db2b76f19e..279394d7b64d 100644
--- a/pkgs/development/libraries/lib2geom/default.nix
+++ b/pkgs/development/libraries/lib2geom/default.nix
@@ -76,18 +76,17 @@ stdenv.mkDerivation rec {
 
   # TODO: Update cmake hook to make it simpler to selectively disable cmake tests: #113829
   checkPhase = let
-    disabledTests =
-      lib.optionals stdenv.isAarch64 [
-        # Broken on all platforms, test just accidentally passes on some.
-        # https://gitlab.com/inkscape/lib2geom/-/issues/63
-        "elliptical-arc-test"
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isMusl [
-        # Fails due to rounding differences
-        # https://gitlab.com/inkscape/lib2geom/-/issues/70
-        "circle-test"
-      ]
-      ;
+    disabledTests = [
+      # Broken on all platforms, test just accidentally passes on some.
+      # https://gitlab.com/inkscape/lib2geom/-/issues/63
+      "elliptical-arc-test"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isMusl [
+      # Fails due to rounding differences
+      # https://gitlab.com/inkscape/lib2geom/-/issues/70
+      "circle-test"
+    ]
+    ;
   in ''
     runHook preCheck
     ctest --output-on-failure -E '^${lib.concatStringsSep "|" disabledTests}$'
