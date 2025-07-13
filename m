From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rehex: 0.63.0 -> 0.63.2
Date: Sun, 13 Jul 2025 17:33:18 +0000
Message-ID: <424869.patch.30ffb1e7c883@nixpkgs.nixlore.dev>
In-Reply-To: <424869@nixpkgs.nixlore.dev>
References: <424869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424869/commits/30ffb1e7c883ee704aeb98e3635af5316af1cd07
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rehex/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/re/rehex/package.nix b/pkgs/by-name/re/rehex/package.nix
index 519029d052ba..231036543d19 100644
--- a/pkgs/by-name/re/rehex/package.nix
+++ b/pkgs/by-name/re/rehex/package.nix
@@ -15,29 +15,25 @@
   lua53Packages,
   perlPackages,
   gtk3,
+  nix-update-script,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation rec {
   pname = "rehex";
-  version = "0.63.0";
+  version = "0.63.2";
 
   src = fetchFromGitHub {
     owner = "solemnwarning";
     repo = "rehex";
     tag = version;
-    hash = "sha256-wFVAytrcRu3Ezy/VcbmXwl+X96QMa5KimjUoP07hmFg=";
+    hash = "sha256-de92lBnn0tp7Awm6PLJw12GfYohXY9m59XPmw7npvOg=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/solemnwarning/rehex/commit/0cfe145e034019952383ad28a431f552a5567f89.patch";
-      hash = "sha256-PmqvjAXjqZM1BuqHHyQC5qXubTDYlE3VR1DiCCx3aeU=";
-    })
-  ];
-
   nativeBuildInputs = [
     pkg-config
     which
+    wrapGAppsHook3
     zip
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libicns ];
 
@@ -71,6 +67,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Reverse Engineers' Hex Editor";
     longDescription = ''
