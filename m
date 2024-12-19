From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blast: fix and enable strictDeps
Date: Thu, 19 Dec 2024 19:57:47 +0000
Message-ID: <366620.patch.c14b26ae25b3@nixpkgs.nixlore.dev>
In-Reply-To: <366620@nixpkgs.nixlore.dev>
References: <366620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366620/commits/c14b26ae25b3270848767bbf4e9ffc19e101fcc7
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/blast/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/biology/blast/default.nix b/pkgs/applications/science/biology/blast/default.nix
index 760137ac382a..239011dd7807 100644
--- a/pkgs/applications/science/biology/blast/default.nix
+++ b/pkgs/applications/science/biology/blast/default.nix
@@ -88,7 +88,10 @@ stdenv.mkDerivation rec {
   '';
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [ perl ];
+  nativeBuildInputs = [
+    cpio
+    perl
+  ];
 
   # perl is necessary in buildInputs so that installed perl scripts get patched
   # correctly
@@ -98,13 +101,15 @@ stdenv.mkDerivation rec {
     gawk
     zlib
     bzip2
-    cpio
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ ApplicationServices ];
+
+  strictDeps = true;
+
   hardeningDisable = [ "format" ];
 
   postInstall = ''
     substituteInPlace $out/bin/get_species_taxids.sh \
-        --replace /bin/rm ${coreutils}/bin/rm
+        --replace /bin/rm ${lib.getExe' coreutils "rm"}
   '';
   patches = [ ./no_slash_bin.patch ];
 
