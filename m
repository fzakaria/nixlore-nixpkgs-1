From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudatext: fix path to cp
Date: Fri, 18 Oct 2024 11:09:52 +0000
Message-ID: <349512.patch.e69c0be4648c@nixpkgs.nixlore.dev>
In-Reply-To: <349512@nixpkgs.nixlore.dev>
References: <349512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349512/commits/e69c0be4648c620ad7e50b9ee53b55366d034ada
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/cudatext/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/cudatext/default.nix b/pkgs/applications/editors/cudatext/default.nix
index 37b79d9815c3..76c4ec5ce960 100644
--- a/pkgs/applications/editors/cudatext/default.nix
+++ b/pkgs/applications/editors/cudatext/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchFromGitHub
+, coreutils
 , lazarus
 , fpc
 , libX11
@@ -53,6 +54,8 @@ stdenv.mkDerivation rec {
     substituteInPlace app/proc_globdata.pas \
       --subst-var out \
       --subst-var-by python3 ${python3}
+    substituteInPlace app/proc_editor_saving.pas \
+      --replace-fail '/bin/cp' "${coreutils}/bin/cp"
   '';
 
   nativeBuildInputs = [ lazarus fpc ]
