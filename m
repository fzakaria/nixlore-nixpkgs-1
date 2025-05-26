From: "Johannes Maier" <johannes.maier@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcli: 2.7.0 -> 2.8.0
Date: Mon, 26 May 2025 07:49:30 +0000
Message-ID: <411044.patch.2e2912943aaa@nixpkgs.nixlore.dev>
In-Reply-To: <411044@nixpkgs.nixlore.dev>
References: <411044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411044/commits/2e2912943aaa2746ed19c9f3f5e4beee0cbbf106
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcli/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gc/gcli/package.nix b/pkgs/by-name/gc/gcli/package.nix
index 36b9e3b2cf93..077afdb30a99 100644
--- a/pkgs/by-name/gc/gcli/package.nix
+++ b/pkgs/by-name/gc/gcli/package.nix
@@ -11,24 +11,15 @@
 
 stdenv.mkDerivation rec {
   pname = "gcli";
-  version = "2.7.0";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "herrhotzenplotz";
     repo = "gcli";
     rev = "v${version}";
-    hash = "sha256-N5dzGhyXPDWcm/cNUSUQt4rR+PzaD1OUssRO3Sdfmoo=";
+    hash = "sha256-s71RImg/N8v9h472upI94Pae/Zlw27f4Kc9SCavP1oY=";
   };
 
-  patches = [
-    # Darwin builds are fixed in master, but the change is unreleased.
-    (fetchpatch {
-      name = "darwin-build-fix.patch";
-      url = "https://github.com/herrhotzenplotz/gcli/commit/720e372250fd363bdd90e9452907508563e30f93.patch";
-      hash = "sha256-TpjIisje20YObN2wf8iQlwHlY5kg0S7xTkUWxAmK+po=";
-    })
-  ];
-
   nativeBuildInputs = [
     pkg-config
     byacc
