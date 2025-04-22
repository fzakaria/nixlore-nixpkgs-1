From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] mlv-app: unbreak on GCC 14
Date: Tue, 22 Apr 2025 03:15:13 +0000
Message-ID: <400723.patch.6f04b65d2dcf@nixpkgs.nixlore.dev>
In-Reply-To: <400723@nixpkgs.nixlore.dev>
References: <400723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400723/commits/6f04b65d2dcf2e6ccb88d409e6e0f7c8e467e0aa
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mlv-app/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/video/mlv-app/default.nix b/pkgs/applications/video/mlv-app/default.nix
index 4d1ae328e125..cfdd4f61e905 100644
--- a/pkgs/applications/video/mlv-app/default.nix
+++ b/pkgs/applications/video/mlv-app/default.nix
@@ -2,6 +2,7 @@
   fetchFromGitHub,
   lib,
   mkDerivation,
+  fetchpatch,
   qmake,
   qtbase,
   qtmultimedia,
@@ -19,6 +20,13 @@ mkDerivation rec {
     sha256 = "sha256-boYnIGDowV4yRxdE98U5ngeAwqi5HTRDFh5gVwW/kN8=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/ilia3101/MLV-App/commit/b7643b1031955f085ade30e27974ddd889a4641f.patch";
+      hash = "sha256-DQkoB+fjshWDLzKouhEQXzpqn78WL+eqo5oTfE9ltEk=";
+    })
+  ];
+
   installPhase = ''
     runHook preInstall
     install -Dm555 -t $out/bin                mlvapp
