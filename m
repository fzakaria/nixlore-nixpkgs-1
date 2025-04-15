From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kexec-tools: Enable update script
Date: Tue, 15 Apr 2025 02:24:09 +0000
Message-ID: <398743.patch.63cfb094e2f8@nixpkgs.nixlore.dev>
In-Reply-To: <398743@nixpkgs.nixlore.dev>
References: <398743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398743/commits/63cfb094e2f80dcff5d00f0d7006f3570ab8c4cf
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Easier regexes cause false-positives with several tags. So this is the
simplest one I've found.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ke/kexec-tools/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/kexec-tools/package.nix b/pkgs/by-name/ke/kexec-tools/package.nix
index f546ac0e3747..cf9d56bf7d45 100644
--- a/pkgs/by-name/ke/kexec-tools/package.nix
+++ b/pkgs/by-name/ke/kexec-tools/package.nix
@@ -5,6 +5,7 @@
   fetchurl,
   fetchpatch,
   nixosTests,
+  gitUpdater,
   zlib,
 }:
 
@@ -47,7 +48,14 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  passthru.tests.kexec = nixosTests.kexec;
+  passthru = {
+    tests.kexec = nixosTests.kexec;
+    updateScript = gitUpdater {
+      url = "https://git.kernel.org/pub/scm/utils/kernel/kexec/kexec-tools.git";
+      rev-prefix = "v";
+      allowedVersions = "^([0-9]+\\.){2}[0-9]+$";
+    };
+  };
 
   meta = with lib; {
     homepage = "http://horms.net/projects/kexec/kexec-tools";
