From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.domain-local-await: fix darwin sandbox build
Date: Sat, 23 Nov 2024 09:16:43 +0000
Message-ID: <358360.patch.65b37917edec@nixpkgs.nixlore.dev>
In-Reply-To: <358360@nixpkgs.nixlore.dev>
References: <358360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358360/commits/65b37917edec8a01cd3d1503380be2fd6dca6d6c
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/domain-local-await/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/domain-local-await/default.nix b/pkgs/development/ocaml-modules/domain-local-await/default.nix
index 9b90e87aa517..a9b5f76839ae 100644
--- a/pkgs/development/ocaml-modules/domain-local-await/default.nix
+++ b/pkgs/development/ocaml-modules/domain-local-await/default.nix
@@ -22,6 +22,7 @@ buildDunePackage rec {
     thread-table
   ];
 
+  __darwinAllowLocalNetworking = true;
   doCheck = true;
 
   checkInputs = [
