From: "Jan Christoph Ebersbach" <jceb@e-jc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Apply suggestions from code review
Date: Mon, 19 Aug 2024 05:27:56 +0000
Message-ID: <335733.patch.420355a4f8f1@nixpkgs.nixlore.dev>
In-Reply-To: <335733@nixpkgs.nixlore.dev>
References: <335733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335733/commits/420355a4f8f1c4290cbf02a349387e752d259ea3
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/xa/xautocfg/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xa/xautocfg/package.nix b/pkgs/by-name/xa/xautocfg/package.nix
index c157a6360363..320dbb19821b 100644
--- a/pkgs/by-name/xa/xautocfg/package.nix
+++ b/pkgs/by-name/xa/xautocfg/package.nix
@@ -6,13 +6,14 @@
   libXi,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xautocfg";
   version = "1.2";
+
   src = fetchFromGitHub {
     owner = "SFTtech";
-    repo = pname;
-    rev = "v${version}";
+    repo = "xautocfg";
+    rev = "refs/tags/v${finalAttrs.version}";
     hash = "sha256-NxfuBknNRicmEAPBeMaNb57gpM0y0t+JmNMKpSNzlQM=";
   };
 
@@ -32,4 +33,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ jceb ];
   };
-}
+})
