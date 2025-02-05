From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] polaris: stop patching version in Cargo.lock
Date: Wed, 05 Feb 2025 15:50:38 +0000
Message-ID: <379645.patch.b45c66f4a927@nixpkgs.nixlore.dev>
In-Reply-To: <379645@nixpkgs.nixlore.dev>
References: <379645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379645/commits/b45c66f4a9270edc6cbcc0f94f0087b712bf9ebd
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/polaris/default.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/servers/polaris/default.nix b/pkgs/servers/polaris/default.nix
index 12292dfa88a5..c22431f4c0a8 100644
--- a/pkgs/servers/polaris/default.nix
+++ b/pkgs/servers/polaris/default.nix
@@ -16,22 +16,11 @@ rustPlatform.buildRustPackage rec {
     owner = "agersant";
     repo = "polaris";
     tag = version;
-    hash = "sha256-uwYNyco4IY6lF+QSVEOVVhZCJ4nRkj8gsgRA0UydLHU=";
-
-    # The polaris version upstream in Cargo.lock is "0.0.0".
-    # We're unable to simply patch it in the patch phase due to
-    # rustPlatform.buildRustPackage fetching dependencies before applying patches.
-    # If we patch it after fetching dependencies we get an error when
-    # validating consistency between the final build and the prefetched deps.
-    postFetch = ''
-      # 'substituteInPlace' does not support multiline replacements?
-      sed -i $out/Cargo.lock -z \
-        -e 's/\[\[package\]\]\nname = "polaris"\nversion = "0.0.0"/[[package]]\nname = "polaris"\nversion = "'"${version}"'"/g'
-    '';
+    hash = "sha256-7VgDySL3LWEuf9ee+w3Wpv3WCNA7DBYFaMMmP7BE/rc=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-EUUxKLLdXgNp7GWTWAkzdNHKogu4Voo8wjeFFzM9iEg=";
+  cargoHash = "sha256-/YvLcawEBpF76evByQ0WMZ9dic5vFcsydbO/6TfN+ts=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.Security
