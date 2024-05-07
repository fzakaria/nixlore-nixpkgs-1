From: "bryn" <bryn.discord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] edgedb: format with nixfmt
Date: Tue, 07 May 2024 07:41:48 +0000
Message-ID: <309768.patch.0f0c2eb381fa@nixpkgs.nixlore.dev>
In-Reply-To: <309768@nixpkgs.nixlore.dev>
References: <309768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309768/commits/0f0c2eb381faf98626a10a6a704220856c502757
X-GitHub-Login: 0x50F1A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/edgedb/default.nix | 28 +++++++++++++++---------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/networking/edgedb/default.nix b/pkgs/tools/networking/edgedb/default.nix
index 2f0786fa6c70..e94ed46364ad 100644
--- a/pkgs/tools/networking/edgedb/default.nix
+++ b/pkgs/tools/networking/edgedb/default.nix
@@ -45,15 +45,22 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  nativeBuildInputs = [makeBinaryWrapper pkg-config perl];
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    pkg-config
+    perl
+  ];
 
   buildInputs =
-    [
-      curl
-    ]
-    ++ lib.optionals stdenv.isDarwin [CoreServices Security libiconv xz];
+    [ curl ]
+    ++ lib.optionals stdenv.isDarwin [
+      CoreServices
+      Security
+      libiconv
+      xz
+    ];
 
-  checkFeatures = [];
+  checkFeatures = [ ];
 
   patches = [
     (substituteAll {
@@ -75,12 +82,13 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://www.edgedb.com/docs/cli/index";
     license = with licenses; [
       asl20
-      /*
-      or
-      */
+      # or
       mit
     ];
-    maintainers = with maintainers; [ahirner kirillrdy];
+    maintainers = with maintainers; [
+      ahirner
+      kirillrdy
+    ];
     mainProgram = "edgedb";
   };
 }
