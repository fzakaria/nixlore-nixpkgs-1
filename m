From: "Vladimir Panteleev" <git@cy.md>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libblockdev: split out Python bindings
Date: Mon, 25 Dec 2023 08:22:36 +0000
Message-ID: <276662.patch.e09aa2ed43d7@nixpkgs.nixlore.dev>
In-Reply-To: <276662@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662/commits/e09aa2ed43d789b3eabe0e51f045965b262136e7
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow overriding Python without requiring that the entire dependency
graph (e.g. udisks) to be built against that Python.
---
 pkgs/development/libraries/libblockdev/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libblockdev/default.nix b/pkgs/development/libraries/libblockdev/default.nix
index 7679aefe5b95..6e0f9858f730 100644
--- a/pkgs/development/libraries/libblockdev/default.nix
+++ b/pkgs/development/libraries/libblockdev/default.nix
@@ -40,12 +40,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-WCMedMkaMMhZbB3iJu3c+CTT3AvOjzOSYP45J+NQEDQ=";
   };
 
-  outputs = [ "out" "dev" "devdoc" ];
+  outputs = [ "out" "dev" "devdoc" "python" ];
 
   postPatch = ''
     patchShebangs scripts
+    substituteInPlace src/python/gi/overrides/Makefile.am \
+      --replace-fail ''\'''${exec_prefix}' '@PYTHON_EXEC_PREFIX@'
   '';
 
+  configureFlags = [
+    "--with-python_prefix=${placeholder "python"}"
+  ];
+
   nativeBuildInputs = [
     autoconf-archive
     autoreconfHook
