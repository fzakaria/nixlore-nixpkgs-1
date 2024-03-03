From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Add patch to work around upstream bug
Date: Sun, 03 Mar 2024 11:39:46 +0000
Message-ID: <292995.patch.d8a325a6f4c7@nixpkgs.nixlore.dev>
In-Reply-To: <292995@nixpkgs.nixlore.dev>
References: <292995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292995/commits/d8a325a6f4c7f333003d365f29e0aab11f0c0ccf
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/freecad/ondsel.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/graphics/freecad/ondsel.nix b/pkgs/applications/graphics/freecad/ondsel.nix
index 5e70ccd2ada2..b2b1e1ba94ec 100644
--- a/pkgs/applications/graphics/freecad/ondsel.nix
+++ b/pkgs/applications/graphics/freecad/ondsel.nix
@@ -30,6 +30,12 @@ let
       yaml-cpp
     ];
 
+    postPatch = ''
+      substituteInPlace src/3rdParty/OndselSolver/OndselSolver.pc.in \
+        --replace-fail "\''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@" "@CMAKE_INSTALL_FULL_LIBDIR@" \
+        --replace-fail "\''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@" "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
+    '';
+
     meta = with lib; {
       # mainProgram = "freecad";
       homepage = "https://ondsel.com/";
