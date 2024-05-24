From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] fixup! merge-ut-dictionaries: init at 0-unstable-2024-08-28
Date: Fri, 24 May 2024 10:20:32 +0000
Message-ID: <314248.patch.47bf9f19a428@nixpkgs.nixlore.dev>
In-Reply-To: <314248@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248/commits/47bf9f19a428b4076d426e559b99463c8336b752
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/merge-ut-dictionaries/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/merge-ut-dictionaries/package.nix b/pkgs/by-name/me/merge-ut-dictionaries/package.nix
index 4f2e87466754..e6b5b6fb51e9 100644
--- a/pkgs/by-name/me/merge-ut-dictionaries/package.nix
+++ b/pkgs/by-name/me/merge-ut-dictionaries/package.nix
@@ -20,6 +20,8 @@
   ],
 }:
 
+assert lib.assertMsg (dictionaries != [ ]) "merge-ut-dictionaries needs at least one dictionary.";
+
 stdenvNoCC.mkDerivation {
   pname = "merge-ut-dictionaries";
   version = "0-unstable-2024-08-28";
@@ -53,7 +55,7 @@ stdenvNoCC.mkDerivation {
           --replace-fail "urllib.request.urlopen" "open" \
           --replace-fail "read().decode()" "read()"
 
-        for dir in ${builtins.toString dictionaries}; do
+        for dir in ${lib.concatStringsSep " " dictionaries}; do
           cp -v $dir/mozcdic-ut-*.txt.tar.bz2 .
         done
       '';
