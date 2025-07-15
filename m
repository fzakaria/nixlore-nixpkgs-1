From: "Saterfield990" <traysaterfield@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mdbtools: fix build failure
Date: Tue, 15 Jul 2025 14:12:28 +0000
Message-ID: <425444.patch.3794b8a20b19@nixpkgs.nixlore.dev>
In-Reply-To: <425444@nixpkgs.nixlore.dev>
References: <425444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425444/commits/3794b8a20b196aa08ef8b6a46f042ff5031b2cb3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbtools/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/md/mdbtools/package.nix b/pkgs/by-name/md/mdbtools/package.nix
index 381245fef2c7..77703f590ead 100644
--- a/pkgs/by-name/md/mdbtools/package.nix
+++ b/pkgs/by-name/md/mdbtools/package.nix
@@ -10,6 +10,7 @@
   autoreconfHook,
   txt2man,
   which,
+  gettext,
 }:
 
 stdenv.mkDerivation rec {
@@ -41,6 +42,10 @@ stdenv.mkDerivation rec {
     readline
   ];
 
+  postUnpack = ''
+    cp -v ${gettext}/share/gettext/m4/lib-{link,prefix,ld}.m4 source/m4
+  '';
+
   enableParallelBuilding = true;
 
   meta = with lib; {
