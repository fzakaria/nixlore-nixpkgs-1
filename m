From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/34] perlPackages.XMLLibXML: Fix build with libxml2 2.12
Date: Tue, 21 Nov 2023 21:30:23 +0000
Message-ID: <269060.patch.aab699837cd6@nixpkgs.nixlore.dev>
In-Reply-To: <269060@nixpkgs.nixlore.dev>
References: <269060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269060/commits/aab699837cd6c347d2853efc80349bc00fb4e291
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also do not remove huge mode test, it was fixed by ae613167db513fcd3a7ec061acc60247ae895715.
---
 pkgs/top-level/perl-packages.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 770709d3edd5..b8f963dc6dd1 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -28589,11 +28589,13 @@ with self; {
       ++ lib.optionals stdenv.isDarwin (with pkgs; [ libiconv zlib ]);
     patches = [
       ../development/perl-modules/XML-LibXML-clang16.patch
+
+      # Fix test with LibXML 2.12
+      (fetchpatch {
+        url = "https://github.com/shlomif/perl-XML-LibXML/commit/c2e705e650bc5569a7ea3b7c7ebace23538be808.patch";
+        hash = "sha256-fGaatLA9xc3rVXfWBzN3AChoMNGq8cWbQPZapsxzqYc=";
+      })
     ];
-    # Remove test that fails after LibXML 2.11 upgrade
-    postPatch = ''
-      rm t/35huge_mode.t
-    '';
     propagatedBuildInputs = [ XMLSAX ];
     meta = {
       description = "Perl Binding for libxml2";
