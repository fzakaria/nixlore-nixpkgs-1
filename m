From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.nix_2_27: Fix cross splices
Date: Sat, 05 Apr 2025 17:45:15 +0000
Message-ID: <396397.patch.509c8e40ad93@nixpkgs.nixlore.dev>
In-Reply-To: <396397@nixpkgs.nixlore.dev>
References: <396397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396397/commits/509c8e40ad938d392f3e4e39adbe7ba05e5997c2
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index a489871452c4..d28d2dcb4910 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -186,7 +186,7 @@ lib.makeExtensible (
       nixComponents_2_27 = nixDependencies.callPackage ./modular/packages.nix {
         version = "2.27.1";
         inherit (self.nix_2_24.meta) maintainers;
-        otherSplices = generateSplicesForNixComponents "nixComponents_2_26";
+        otherSplices = generateSplicesForNixComponents "nixComponents_2_27";
         src = fetchFromGitHub {
           owner = "NixOS";
           repo = "nix";
