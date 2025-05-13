From: "mangoiv" <contact@mangoiv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libspelling: move gtksourceview5 from buildInputs to propagatedBuildInputs
Date: Tue, 13 May 2025 15:50:59 +0000
Message-ID: <406778.patch.8f10c7d447ed@nixpkgs.nixlore.dev>
In-Reply-To: <406778@nixpkgs.nixlore.dev>
References: <406778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406778/commits/8f10c7d447ede0b69ecbca64e3c887fbc66917ce
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libspelling/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libspelling/package.nix b/pkgs/by-name/li/libspelling/package.nix
index 0a81e31aa843..56ed10dbf688 100644
--- a/pkgs/by-name/li/libspelling/package.nix
+++ b/pkgs/by-name/li/libspelling/package.nix
@@ -42,14 +42,19 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    glib
-    gtk4
-    gtksourceview5
     enchant
     icu
     libsysprof-capture
   ];
 
+  propagatedBuildInputs = [
+    # These were moved from buildInputs because they are
+    # listed in `Requires` key of `libspelling-1.pc`
+    glib
+    gtk4
+    gtksourceview5
+  ];
+
   postFixup = ''
     # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
     moveToOutput "share/doc" "$devdoc"
