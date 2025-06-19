From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minijail: install man pages
Date: Thu, 19 Jun 2025 09:40:34 +0000
Message-ID: <418114.patch.e87d1a7dae25@nixpkgs.nixlore.dev>
In-Reply-To: <418114@nixpkgs.nixlore.dev>
References: <418114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418114/commits/e87d1a7dae254b55d93bc102590b69afb891955f
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/minijail/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/system/minijail/default.nix b/pkgs/tools/system/minijail/default.nix
index a9d037705515..136f62758439 100644
--- a/pkgs/tools/system/minijail/default.nix
+++ b/pkgs/tools/system/minijail/default.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitiles,
   libcap,
+  installShellFiles,
 }:
 
 stdenv.mkDerivation rec {
@@ -17,6 +18,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libcap ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
   makeFlags = [
     "ECHO=echo"
     "LIBDIR=$(out)/lib"
@@ -40,6 +43,8 @@ stdenv.mkDerivation rec {
     cp -v *.pc $out/lib/pkgconfig
     cp -v libminijail.h scoped_minijail.h $out/include/chromeos
     cp -v minijail0 $out/bin
+
+    installManPage minijail0.1 minijail0.5
   '';
 
   enableParallelBuilding = true;
