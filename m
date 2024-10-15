From: "Amy Pennucci" <apennucci@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libtomcrypt: add a dev output
Date: Tue, 15 Oct 2024 22:30:22 +0000
Message-ID: <348905.patch.1a7c58831c3f@nixpkgs.nixlore.dev>
In-Reply-To: <348905@nixpkgs.nixlore.dev>
References: <348905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348905/commits/1a7c58831c3ff9cfae666c301e37175f46214718
X-GitHub-Login: deldotbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtomcrypt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libtomcrypt/default.nix b/pkgs/development/libraries/libtomcrypt/default.nix
index 6168e5cebec3..9ba8da5dd52d 100644
--- a/pkgs/development/libraries/libtomcrypt/default.nix
+++ b/pkgs/development/libraries/libtomcrypt/default.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ libtool ];
   buildInputs = [ libtommath ];
 
+  outputs = [ "out" "dev" ];
+
   postPatch = ''
     substituteInPlace makefile.shared --replace "LIBTOOL:=glibtool" "LIBTOOL:=libtool"
   '';
