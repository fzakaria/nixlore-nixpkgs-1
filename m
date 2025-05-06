From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lon: add updateScript
Date: Tue, 06 May 2025 12:28:50 +0000
Message-ID: <404623.patch.ebc07a4485c0@nixpkgs.nixlore.dev>
In-Reply-To: <404623@nixpkgs.nixlore.dev>
References: <404623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404623/commits/ebc07a4485c03e8a2cbaffdb12052c4d565a9121
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lon/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/lo/lon/package.nix b/pkgs/by-name/lo/lon/package.nix
index c4a38122e772..613ba21e5f7a 100644
--- a/pkgs/by-name/lo/lon/package.nix
+++ b/pkgs/by-name/lo/lon/package.nix
@@ -5,6 +5,7 @@
   makeBinaryWrapper,
   nix-prefetch-git,
   gitMinimal,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -34,6 +35,10 @@ rustPlatform.buildRustPackage rec {
     }
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Lock & update Nix dependencies";
     homepage = "https://github.com/nikstur/lon";
