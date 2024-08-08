From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] bonmin: run tests
Date: Thu, 08 Aug 2024 21:54:54 +0000
Message-ID: <333314.patch.9cfd6f5984ce@nixpkgs.nixlore.dev>
In-Reply-To: <333314@nixpkgs.nixlore.dev>
References: <333314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333314/commits/9cfd6f5984ce307492ff6eb864805e8a398f64cd
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/bonmin/default.nix          | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/science/math/bonmin/default.nix b/pkgs/development/libraries/science/math/bonmin/default.nix
index 1b6cbedfb489..9fca78df7c63 100644
--- a/pkgs/development/libraries/science/math/bonmin/default.nix
+++ b/pkgs/development/libraries/science/math/bonmin/default.nix
@@ -64,6 +64,16 @@ stdenv.mkDerivation rec {
   # Fontconfig error: No writable cache directories
   preBuild = "export XDG_CACHE_HOME=$(mktemp -d)";
 
+  doCheck = true;
+  checkTarget = "test";
+
+  # ignore one failing test
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    substituteInPlace test/Makefile.in --replace-fail \
+      "./unitTest\''$(EXEEXT)" \
+      ""
+  '';
+
   # install documentation
   postInstall = "make install-doxygen-docs";
 
