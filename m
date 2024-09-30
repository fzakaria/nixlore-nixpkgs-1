From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] simg2img: fix GCC 14 build
Date: Mon, 30 Sep 2024 17:23:42 +0000
Message-ID: <345554.patch.638fe294cdf6@nixpkgs.nixlore.dev>
In-Reply-To: <345554@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554/commits/638fe294cdf62f860820d1c4a508d18a8c487af1
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simg2img/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/si/simg2img/package.nix b/pkgs/by-name/si/simg2img/package.nix
index da1617ec63f5..a3bc4d4bdbc6 100644
--- a/pkgs/by-name/si/simg2img/package.nix
+++ b/pkgs/by-name/si/simg2img/package.nix
@@ -17,6 +17,17 @@ stdenv.mkDerivation rec {
     hash = "sha256-sNHdSbms35YnENASFEG+VMLJGkV/JAlQUVMquDrePDc=";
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
 
   makeFlags = [
