From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] moosefs: remove "with lib;" in meta
Date: Thu, 03 Oct 2024 15:33:48 +0000
Message-ID: <346193.patch.dc279152f213@nixpkgs.nixlore.dev>
In-Reply-To: <346193@nixpkgs.nixlore.dev>
References: <346193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346193/commits/dc279152f21368d13524315be801e6d1e8689d02
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/moosefs/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/filesystems/moosefs/default.nix b/pkgs/tools/filesystems/moosefs/default.nix
index 4911866fb4c7..7272e3e4811e 100644
--- a/pkgs/tools/filesystems/moosefs/default.nix
+++ b/pkgs/tools/filesystems/moosefs/default.nix
@@ -50,11 +50,11 @@ stdenv.mkDerivation rec {
 
   passthru.tests = { inherit (nixosTests) moosefs; };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://moosefs.com";
     description = "Open Source, Petabyte, Fault-Tolerant, Highly Performing, Scalable Network Distributed File System";
-    platforms = platforms.unix;
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ mfossen markuskowa ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ mfossen markuskowa ];
   };
 }
