From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spoofer: enable parallel building
Date: Wed, 04 Sep 2024 21:40:05 +0000
Message-ID: <339633.patch.4af52b7b1d16@nixpkgs.nixlore.dev>
In-Reply-To: <339633@nixpkgs.nixlore.dev>
References: <339633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339633/commits/4af52b7b1d167b7c52d91fa647c199832209511f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested at -j20.
---
 pkgs/tools/networking/spoofer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/spoofer/default.nix b/pkgs/tools/networking/spoofer/default.nix
index bf969ae5d1f5..c022aad78238 100644
--- a/pkgs/tools/networking/spoofer/default.nix
+++ b/pkgs/tools/networking/spoofer/default.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation rec {
 
   dontWrapQtApps = true;
 
+  enableParallelBuilding = true;
+
   meta = with lib; {
     homepage = "https://www.caida.org/projects/spoofer";
     description = "Assess and report on deployment of source address validation";
