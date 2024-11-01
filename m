From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] electron-cash: use --replace-fail instead of --replace
Date: Fri, 01 Nov 2024 19:09:24 +0000
Message-ID: <352956.patch.2e9a045568a9@nixpkgs.nixlore.dev>
In-Reply-To: <352956@nixpkgs.nixlore.dev>
References: <352956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352956/commits/2e9a045568a9237fb0f45337e940e0718b715f94
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electron-cash/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/electron-cash/default.nix b/pkgs/applications/misc/electron-cash/default.nix
index b58a6c6f1d2b..65e0d986a8b0 100644
--- a/pkgs/applications/misc/electron-cash/default.nix
+++ b/pkgs/applications/misc/electron-cash/default.nix
@@ -62,15 +62,15 @@ python3Packages.buildPythonApplication rec {
 
   postPatch = ''
     substituteInPlace contrib/requirements/requirements.txt \
-      --replace "qdarkstyle==2.6.8" "qdarkstyle<3"
+      --replace-fail "qdarkstyle==2.6.8" "qdarkstyle<3"
 
     substituteInPlace setup.py \
-      --replace "(share_dir" "(\"share\""
+      --replace-fail "(share_dir" "(\"share\""
   '';
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace $out/share/applications/electron-cash.desktop \
-      --replace "Exec=electron-cash" "Exec=$out/bin/electron-cash"
+      --replace-fail "Exec=electron-cash" "Exec=$out/bin/electron-cash"
   '';
 
   # If secp256k1 wasn't added to the library path, the following warning is given:
