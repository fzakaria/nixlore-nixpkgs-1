From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openpam: enable parallel building
Date: Sat, 18 Nov 2023 13:35:27 +0000
Message-ID: <268308.patch.dfdddb4568a2@nixpkgs.nixlore.dev>
In-Reply-To: <268308@nixpkgs.nixlore.dev>
References: <268308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268308/commits/dfdddb4568a2cf5158101d565262758cfeac2f69
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested at -j8.
---
 pkgs/development/libraries/openpam/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/openpam/default.nix b/pkgs/development/libraries/openpam/default.nix
index 1476daedaf84..56506306d1e6 100644
--- a/pkgs/development/libraries/openpam/default.nix
+++ b/pkgs/development/libraries/openpam/default.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
 
+  enableParallelBuilding = true;
+
   meta = with lib; {
     homepage = "https://www.openpam.org";
     description = "An open source PAM library that focuses on simplicity, correctness, and cleanliness";
