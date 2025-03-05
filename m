From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flaresolverr: fix startup issue by disabling GPU acceleration
Date: Wed, 05 Mar 2025 07:54:41 +0000
Message-ID: <387225.patch.992ce001c3e8@nixpkgs.nixlore.dev>
In-Reply-To: <387225@nixpkgs.nixlore.dev>
References: <387225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387225/commits/992ce001c3e8a7280c9dd5a6fdcc46f8168830bb
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flaresolverr/package.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flaresolverr/package.nix b/pkgs/by-name/fl/flaresolverr/package.nix
index 85b2d93857c1..7dfda97b46f7 100644
--- a/pkgs/by-name/fl/flaresolverr/package.nix
+++ b/pkgs/by-name/fl/flaresolverr/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
 
   makeWrapper,
+  runCommand,
 
   chromium,
   python3,
@@ -29,6 +30,20 @@ let
       websockets
     ]
   );
+
+  chromium-wrapped =
+    runCommand "chromium-wrapped"
+      {
+        nativeBuildInputs = [ makeWrapper ];
+        meta.mainProgram = "chromium";
+      }
+      ''
+        mkdir -p $out/bin
+        makeWrapper \
+          ${chromium}/bin/chromium \
+          $out/bin/chromium \
+          --add-flags "--disable-gpu"
+      '';
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "flaresolverr";
@@ -52,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/utils.py \
       --replace-fail \
         'CHROME_EXE_PATH = None' \
-        'CHROME_EXE_PATH = "${lib.getExe chromium}"' \
+        'CHROME_EXE_PATH = "${lib.getExe chromium-wrapped}"' \
       --replace-fail \
         'PATCHED_DRIVER_PATH = None' \
         'PATCHED_DRIVER_PATH = "${lib.getExe undetected-chromedriver}"'
@@ -77,9 +92,10 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/FlareSolverr/FlareSolverr/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = licenses.mit;
     mainProgram = "flaresolverr";
-    maintainers = with maintainers; [ paveloom ];
+    maintainers = with maintainers; [
+      paveloom
+      xddxdd
+    ];
     inherit (undetected-chromedriver.meta) platforms;
-    # See https://github.com/NixOS/nixpkgs/issues/332776
-    broken = true;
   };
 })
