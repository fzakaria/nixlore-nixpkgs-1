From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sollya: fix cross build
Date: Wed, 08 Jan 2025 15:26:03 +0000
Message-ID: <372167.patch.52c7841759d5@nixpkgs.nixlore.dev>
In-Reply-To: <372167@nixpkgs.nixlore.dev>
References: <372167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372167/commits/52c7841759d57461665ebc9ea590279e0c7a764f
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sollya/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/so/sollya/package.nix b/pkgs/by-name/so/sollya/package.nix
index 8879712efcf1..e1c3a9868cc5 100644
--- a/pkgs/by-name/so/sollya/package.nix
+++ b/pkgs/by-name/so/sollya/package.nix
@@ -26,6 +26,10 @@ stdenv.mkDerivation rec {
     fplll
   ];
 
+  configureFlags = [
+    "--with-xml2-config=${lib.getExe' (lib.getDev libxml2) "xml2-config"}"
+  ];
+
   doCheck = true;
 
   meta = with lib; {
