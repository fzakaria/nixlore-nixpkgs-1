From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] mmex: remove code for macOS < 11
Date: Sat, 04 Jan 2025 22:10:48 +0000
Message-ID: <370995.patch.c10bb4c2a6a6@nixpkgs.nixlore.dev>
In-Reply-To: <370995@nixpkgs.nixlore.dev>
References: <370995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370995/commits/c10bb4c2a6a6a878df48772cee59421137357655
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/mmex/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/office/mmex/default.nix b/pkgs/applications/office/mmex/default.nix
index af29fa9e9b05..c45500832f64 100644
--- a/pkgs/applications/office/mmex/default.nix
+++ b/pkgs/applications/office/mmex/default.nix
@@ -39,15 +39,10 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  postPatch =
-    lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
-      substituteInPlace src/platfdep_mac.mm \
-        --replace "appearance.name == NSAppearanceNameDarkAqua" "NO"
-    ''
-    + lib.optionalString (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isx86_64) ''
-      substituteInPlace 3rd/CMakeLists.txt \
-        --replace "-msse4.2 -maes" ""
-    '';
+  postPatch = lib.optionalString (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isx86_64) ''
+    substituteInPlace 3rd/CMakeLists.txt \
+      --replace "-msse4.2 -maes" ""
+  '';
 
   nativeBuildInputs =
     [
