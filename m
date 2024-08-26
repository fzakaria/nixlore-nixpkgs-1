From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starship: add patch for CVE-2024-41815
Date: Mon, 26 Aug 2024 21:43:59 +0000
Message-ID: <337567.patch.c2fb017dd303@nixpkgs.nixlore.dev>
In-Reply-To: <337567@nixpkgs.nixlore.dev>
References: <337567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337567/commits/c2fb017dd30349289b104278d34fe10a30d25f7d
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/starship/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
index ce82cb7745c7..93db870a2607 100644
--- a/pkgs/tools/misc/starship/default.nix
+++ b/pkgs/tools/misc/starship/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 , rustPlatform
 , installShellFiles
 , cmake
@@ -22,6 +23,14 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-3IO9hHuhzJsCHU/6BA5ylEKQI2ik6ZiRul/iO/vzii4=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2024-41815.patch";
+      url = "https://github.com/starship/starship/commit/cfc58161e0ec595db90af686ad77a73df6d44d74.patch";
+      hash = "sha256-JlhrcCsvIMH1XnFsx2b65Kbbe9Hsy7ffUMha1BISwtI=";
+    })
+  ];
+
   nativeBuildInputs = [ installShellFiles cmake ];
 
   buildInputs = lib.optionals stdenv.isDarwin [ Security Foundation Cocoa ];
