From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] multipath-tools: fix strictDeps = true
Date: Thu, 14 Nov 2024 07:43:06 +0000
Message-ID: <355844.patch.9b7702a00fd4@nixpkgs.nixlore.dev>
In-Reply-To: <355844@nixpkgs.nixlore.dev>
References: <355844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355844/commits/9b7702a00fd4a9a54f5e2387fdfbcabfabfd1177
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multipath-tools/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/multipath-tools/package.nix b/pkgs/by-name/mu/multipath-tools/package.nix
index 9fe8630e2275..d1c5edb7b1bb 100644
--- a/pkgs/by-name/mu/multipath-tools/package.nix
+++ b/pkgs/by-name/mu/multipath-tools/package.nix
@@ -61,6 +61,7 @@ stdenv.mkDerivation rec {
     systemd
     util-linuxMinimal # for libmount
   ];
+  strictDeps = true;
 
   makeFlags = [
     "LIB=lib"
@@ -77,7 +78,7 @@ stdenv.mkDerivation rec {
     # skip test attempting to access /sys/dev/block
     substituteInPlace tests/Makefile --replace-fail ' devt ' ' '
   '';
-  nativeCheckInputs = [ cmocka ];
+  checkInputs = [ cmocka ];
 
   passthru.tests = { inherit (nixosTests) iscsi-multipath-root; };
 
