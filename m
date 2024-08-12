From: "Thibault Duplessis" <t@lichess.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishnet: 2.7.1 -> 2.9.3
Date: Mon, 12 Aug 2024 19:41:41 +0000
Message-ID: <334214.patch.bcb1c6f82b6a@nixpkgs.nixlore.dev>
In-Reply-To: <334214@nixpkgs.nixlore.dev>
References: <334214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334214/commits/bcb1c6f82b6a6f6853269e534a6dd87feaf6d160
X-GitHub-Login: ornicar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fishnet now uses 2 NNUE files.
The `postBuild` hook is now superfluous, I removed it.
---
 pkgs/servers/fishnet/default.nix | 36 +++++++++++++++++---------------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/pkgs/servers/fishnet/default.nix b/pkgs/servers/fishnet/default.nix
index 95e90ed98b7a..f7f2dac86085 100644
--- a/pkgs/servers/fishnet/default.nix
+++ b/pkgs/servers/fishnet/default.nix
@@ -5,41 +5,43 @@
 }:
 
 let
-  nnueFile = "nn-5af11540bbfe.nnue";
-  nnue = fetchurl {
-    url = "https://tests.stockfishchess.org/api/nn/${nnueFile}";
-    hash = "sha256-WvEVQLv+/LVOOMXdAAyrS0ad+nWZodVb5dJyLCCokps=";
+  # These files can be found in Stockfish/src/evaluate.h
+  nnueBigFile = "nn-31337bea577c.nnue";
+  nnueBig = fetchurl {
+    url = "https://tests.stockfishchess.org/api/nn/${nnueBigFile}";
+    sha256 = "sha256-MTN76ld8W00LPlQYGGGJ7k9Yuq6rjX9vO9BXisp/d9k=";
   };
-in
-rustPlatform.buildRustPackage rec {
+  nnueSmallFile = "nn-37f18f62d772.nnue";
+  nnueSmall = fetchurl {
+    url = "https://tests.stockfishchess.org/api/nn/${nnueSmallFile}";
+    sha256 = "sha256-N/GPYtdy8xB+HWqso4mMEww8hvKrY+ZVX7vKIGNaiZ0=";
+  };
+in rustPlatform.buildRustPackage rec {
   pname = "fishnet";
-  version = "2.7.1";
+  version = "2.9.3";
 
   src = fetchFromGitHub {
     owner = "lichess-org";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-q73oGQYSWx1aFy9IvbGpecOoc0wLEY2IzJH9GufnvCs=";
+    hash = "sha256-HlCnUJBhIhooBvQVz1SDfiifXIBkBlH2dEq+C9al7qI=";
     fetchSubmodules = true;
   };
 
   postPatch = ''
-    cp -v '${nnue}' 'Stockfish/src/${nnueFile}'
-    cp -v '${nnue}' 'Fairy-Stockfish/src/${nnueFile}'
-  '';
-
-  # Copying again bacause the file is deleted during build.
-  postBuild = ''
-    cp -v '${nnue}' 'Stockfish/src/${nnueFile}'
+    cp -v '${nnueBig}' 'Stockfish/src/${nnueBigFile}'
+    cp -v '${nnueBig}' 'Fairy-Stockfish/src/${nnueBigFile}'
+    cp -v '${nnueSmall}' 'Stockfish/src/${nnueSmallFile}'
+    cp -v '${nnueSmall}' 'Fairy-Stockfish/src/${nnueSmallFile}'
   '';
 
-  cargoHash = "sha256-NO3u2ZXSiDQnZ/FFZLOtTnQoGMyN9pSI4sqGIXtjEcI=";
+  cargoHash = "sha256-Fb28XNhCt88PFnJ4s0I80L/rLJtBTEZ8Xd/68MYFoLs=";
 
   meta = with lib; {
     description = "Distributed Stockfish analysis for lichess.org";
     homepage = "https://github.com/lichess-org/fishnet";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ tu-maurice ];
+    maintainers = with maintainers; [ tu-maurice thibaultd ];
     platforms = [ "aarch64-linux" "x86_64-linux" ];
     mainProgram = "fishnet";
   };
