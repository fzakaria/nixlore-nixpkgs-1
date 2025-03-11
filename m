From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dirdiff: fix build with gcc 14
Date: Tue, 11 Mar 2025 06:09:37 +0000
Message-ID: <388896.patch.719b14579af7@nixpkgs.nixlore.dev>
In-Reply-To: <388896@nixpkgs.nixlore.dev>
References: <388896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388896/commits/719b14579af704b7242cb9b25f1c8eb04206a8e1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dirdiff/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/di/dirdiff/package.nix b/pkgs/by-name/di/dirdiff/package.nix
index d49b82741c85..3923a007f3e4 100644
--- a/pkgs/by-name/di/dirdiff/package.nix
+++ b/pkgs/by-name/di/dirdiff/package.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation rec {
           --subst-var-by tcl ${tcl} \
           --subst-var-by tk ${tk}
     done
+
+    sed -i "1i #include <unistd.h>" filecmp.c
   '';
 
   env = {
