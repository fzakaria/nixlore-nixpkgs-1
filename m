From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csdr: fix build with GCC 14 for ARM
Date: Fri, 20 Dec 2024 10:02:41 +0000
Message-ID: <366762.patch.913935d3577d@nixpkgs.nixlore.dev>
In-Reply-To: <366762@nixpkgs.nixlore.dev>
References: <366762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366762/commits/913935d3577d0572034d0c6abf63942ac0982797
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csdr/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cs/csdr/package.nix b/pkgs/by-name/cs/csdr/package.nix
index 9170ea63cd0b..76d137b49e1f 100644
--- a/pkgs/by-name/cs/csdr/package.nix
+++ b/pkgs/by-name/cs/csdr/package.nix
@@ -19,6 +19,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-LdVzeTTIvDQIXRdcz/vpQu/fUgtE8nx1kIEfoiwxrUg=";
   };
 
+  postPatch = ''
+    # function is not defined in any headers but used in libcsdr.c
+    echo "int errhead();" >> src/predefined.h
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
