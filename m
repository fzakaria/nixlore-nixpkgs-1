From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simg2img: fix GCC 14 build
Date: Wed, 08 Jan 2025 09:12:16 +0000
Message-ID: <372073.patch.50689bed7fe0@nixpkgs.nixlore.dev>
In-Reply-To: <372073@nixpkgs.nixlore.dev>
References: <372073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372073/commits/50689bed7fe0718ee741def9cc7f3da24a3d5e44
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simg2img/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/si/simg2img/package.nix b/pkgs/by-name/si/simg2img/package.nix
index 69ac44257aa5..a7ecd092bc51 100644
--- a/pkgs/by-name/si/simg2img/package.nix
+++ b/pkgs/by-name/si/simg2img/package.nix
@@ -11,6 +11,17 @@ stdenv.mkDerivation rec {
     sha256 = "1xm9kaqs2w8c7a4psv78gv66gild88mpgjn5lj087d7jh1jxy7bf";
   };
 
+  # fix GCC 14 error
+  # https://github.com/anestisb/android-simg2img/pull/41
+  postPatch = ''
+    substituteInPlace backed_block.cpp \
+      --replace-fail 'calloc(sizeof(struct backed_block_list), 1));' 'calloc(1, sizeof(struct backed_block_list)));'
+    substituteInPlace sparse.cpp \
+      --replace-fail 'calloc(sizeof(struct sparse_file), 1));' 'calloc(1, sizeof(struct sparse_file)));'
+    substituteInPlace simg2simg.cpp \
+      --replace-fail 'calloc(sizeof(struct sparse_file*), files);' 'calloc(files, sizeof(struct sparse_file*));'
+  '';
+
   buildInputs = [ zlib ];
 
   makeFlags = [ "PREFIX=$(out)" "DEP_CXX:=$(CXX)" ];
