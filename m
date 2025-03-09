From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdk4: unstable-2021-04-27 -> 4.2-unstable-2024-08-16
Date: Sun, 09 Mar 2025 15:58:28 +0000
Message-ID: <388460.patch.2dfa8c9adeaa@nixpkgs.nixlore.dev>
In-Reply-To: <388460@nixpkgs.nixlore.dev>
References: <388460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388460/commits/2dfa8c9adeaa7dd43d5eebd89bc2b499a05bb055
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdk4/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/md/mdk4/package.nix b/pkgs/by-name/md/mdk4/package.nix
index 3a22b961b215..eda72b4882fd 100644
--- a/pkgs/by-name/md/mdk4/package.nix
+++ b/pkgs/by-name/md/mdk4/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "mdk4";
-  version = "unstable-2021-04-27";
+  version = "4.2-unstable-2024-08-16";
 
   src = fetchFromGitHub {
     owner = "aircrack-ng";
     repo = "mdk4";
-    rev = "e94422ce8e4b8dcd132d658345814df7e63bfa41";
-    sha256 = "sha256-pZS7HQBKlSZJGqoZlSyBUzXC3osswcB56cBzgm+Sbwg=";
+    rev = "36ca143a2e6c0b75b5ec60143b0c5eddd3d2970c";
+    hash = "sha256-iwESQgvt9gLQeDKVkf9KcztQmjdCLOE0+Q0FlfbbjEU=";
   };
 
   preBuild = ''
@@ -37,11 +37,13 @@ stdenv.mkDerivation {
     "SBINDIR=$(PREFIX)/bin"
   ];
 
-  meta = with lib; {
+  enableParallelBuilding = true;
+
+  meta = {
     description = "Tool that injects data into wireless networks";
     homepage = "https://github.com/aircrack-ng/mdk4";
-    maintainers = with maintainers; [ moni ];
-    license = licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ moni ];
+    license = lib.licenses.gpl3Plus;
     mainProgram = "mdk4";
   };
 }
