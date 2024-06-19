From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] qmplay2: create symlink at postInstall
Date: Wed, 19 Jun 2024 15:47:20 +0000
Message-ID: <321056.patch.eec12ba4fd4a@nixpkgs.nixlore.dev>
In-Reply-To: <321056@nixpkgs.nixlore.dev>
References: <321056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321056/commits/eec12ba4fd4a88ac0a219b8c4b72e1b092bf3efc
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmplay2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
index f28084047c7c..89275e9f7d49 100644
--- a/pkgs/by-name/qm/qmplay2/package.nix
+++ b/pkgs/by-name/qm/qmplay2/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Because we think it is better to use only lowercase letters!
   # But sometimes we come across case-insensitive filesystems...
-  postFixup = ''
+  postInstall = ''
     [ -e $out/bin/qmplay2 ] || ln -s $out/bin/QMPlay2 $out/bin/qmplay2
   '';
 
