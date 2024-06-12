From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] libdevil: Retarget substitute command
Date: Wed, 12 Jun 2024 12:35:19 +0000
Message-ID: <319312.patch.adf72c84ce42@nixpkgs.nixlore.dev>
In-Reply-To: <319312@nixpkgs.nixlore.dev>
References: <319312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319312/commits/adf72c84ce42d3ba1d18140f676d6b1b6ec92ead
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`test/Makefile.in` is not included but we can apply the same substitute
to `test/Makefile.am`.
---
 pkgs/development/libraries/libdevil/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libdevil/default.nix b/pkgs/development/libraries/libdevil/default.nix
index 2e3af6cbc471..63ca4877da65 100644
--- a/pkgs/development/libraries/libdevil/default.nix
+++ b/pkgs/development/libraries/libdevil/default.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   postPatch = ''
-    for a in test/Makefile.in test/format_test/format_checks.sh.in ; do
+    for a in test/Makefile.am test/format_test/format_checks.sh.in ; do
       substituteInPlace $a \
         --replace /bin/bash ${runtimeShell}
     done
