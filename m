From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib/licenses: correct zsh to mit-modern
Date: Sun, 11 Aug 2024 14:07:23 +0000
Message-ID: <333915.patch.0984590b4ebc@nixpkgs.nixlore.dev>
In-Reply-To: <333915@nixpkgs.nixlore.dev>
References: <333915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333915/commits/0984590b4ebc9a7af88df52ed80fe755fbe86544
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                            | 11 ++++++-----
 pkgs/shells/zsh/zsh-completions/default.nix |  2 +-
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index dcadaa7216dc..9f7297303074 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -879,6 +879,12 @@ lib.mapAttrs mkLicense ({
     fullName = "feh License";
   };
 
+  mit-modern = {
+    # Also known as Zsh license
+    spdxId = "MIT-Modern-Variant";
+    fullName = "MIT License Modern Variant";
+  };
+
   mitAdvertising = {
     spdxId = "MIT-advertising";
     fullName = "Enlightenment License (e16)";
@@ -1311,11 +1317,6 @@ lib.mapAttrs mkLicense ({
     fullName = "zlib License";
   };
 
-  zsh = {
-    url = "https://github.com/zsh-users/zsh/blob/master/LICENCE";
-    fullName = "Zsh License";
-  };
-
   zpl20 = {
     spdxId = "ZPL-2.0";
     fullName = "Zope Public License 2.0";
diff --git a/pkgs/shells/zsh/zsh-completions/default.nix b/pkgs/shells/zsh/zsh-completions/default.nix
index a32d56bedd1f..0bb2c8726719 100644
--- a/pkgs/shells/zsh/zsh-completions/default.nix
+++ b/pkgs/shells/zsh/zsh-completions/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
       bsd3
       isc
       mit
-      zsh
+      mit-modern
     ];
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.olejorgenb ];
