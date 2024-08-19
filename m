From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert #314299: dhcpcd: 10.0.6 -> 10.0.8
Date: Mon, 19 Aug 2024 11:28:26 +0000
Message-ID: <335789.patch.2fd8d2999e02@nixpkgs.nixlore.dev>
In-Reply-To: <335789@nixpkgs.nixlore.dev>
References: <335789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335789/commits/2fd8d2999e02a2d3283f7d7f03f3a307963a60f7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b61f60731b4600799b9ec0091b5ab3d887b7b535, reversing
changes made to 6ba84299e5540999ac0953d9bd9c0d33515203d0.

This caused flakiness in nixosTests.networking.scripted.dhcpSimple; see
https://github.com/NixOS/nixpkgs/pull/314299#issuecomment-2296275679
---
 pkgs/tools/networking/dhcpcd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/dhcpcd/default.nix b/pkgs/tools/networking/dhcpcd/default.nix
index 0c95684286ab..077d2f416438 100644
--- a/pkgs/tools/networking/dhcpcd/default.nix
+++ b/pkgs/tools/networking/dhcpcd/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "dhcpcd";
-  version = "10.0.8";
+  version = "10.0.6";
 
   src = fetchFromGitHub {
     owner = "NetworkConfiguration";
     repo = "dhcpcd";
     rev = "v${version}";
-    sha256 = "sha256-kM+mdB7ul9NYHOEAJtp3M57M2MellrCoY/SaPWFLEpQ=";
+    sha256 = "sha256-tNC5XCA8dShaTIff15mQz8v+YK9sZkRNLCX5qnlpxx4=";
   };
 
   nativeBuildInputs = [ pkg-config ];
