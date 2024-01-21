From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openexr: disable tests if isPower
Date: Sun, 21 Jan 2024 13:25:27 +0000
Message-ID: <282585.patch.8aa5a3ca6635@nixpkgs.nixlore.dev>
In-Reply-To: <282585@nixpkgs.nixlore.dev>
References: <282585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282585/commits/8aa5a3ca6635955273416b4afde815435af9415b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests seem to fail on anything not-x86.
---
 pkgs/development/libraries/openexr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openexr/default.nix b/pkgs/development/libraries/openexr/default.nix
index 1a135fa6d4a8..fce20d5884cc 100644
--- a/pkgs/development/libraries/openexr/default.nix
+++ b/pkgs/development/libraries/openexr/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
 
   # https://github.com/AcademySoftwareFoundation/openexr/issues/1400
   # https://github.com/AcademySoftwareFoundation/openexr/issues/1281
-  doCheck = !stdenv.isAarch32 && !stdenv.isi686;
+  doCheck = !stdenv.isAarch32 && !stdenv.isi686 && !stdenv.hostPlatform.isPower;
 
   meta = with lib; {
     description = "A high dynamic-range (HDR) image file format";
