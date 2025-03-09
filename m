From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanif: fix build
Date: Sun, 09 Mar 2025 03:01:37 +0000
Message-ID: <388351.patch.0940ab12aea6@nixpkgs.nixlore.dev>
In-Reply-To: <388351@nixpkgs.nixlore.dev>
References: <388351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388351/commits/0940ab12aea663e63957a10bbc3dd3ade7b30bae
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanif/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/kanif/package.nix b/pkgs/by-name/ka/kanif/package.nix
index 5a2658c6247b..7ac73915f335 100644
--- a/pkgs/by-name/ka/kanif/package.nix
+++ b/pkgs/by-name/ka/kanif/package.nix
@@ -15,11 +15,18 @@ stdenv.mkDerivation rec {
     sha256 = "3f0c549428dfe88457c1db293cfac2a22b203f872904c3abf372651ac12e5879";
   };
 
+  nativeBuildInputs = [
+    perl
+    taktuk
+  ];
+
   preBuild = ''
-    substituteInPlace ./kanif --replace "/usr/bin/perl" "${perl}/bin/perl"
-    substituteInPlace ./kanif --replace '$taktuk_command = "taktuk";' '$taktuk_command = "${taktuk}/bin/taktuk";'
+    substituteInPlace ./kanif --replace-fail "/usr/bin/perl" "${perl}/bin/perl"
+    substituteInPlace ./kanif --replace-fail '$taktuk_command = "taktuk";' '$taktuk_command = "${taktuk}/bin/taktuk";'
   '';
 
+  strictDeps = true;
+
   meta = {
     description = "Cluster management and administration swiss army knife";
     longDescription = ''
