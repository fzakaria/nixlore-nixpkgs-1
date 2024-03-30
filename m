From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] harmonia: cherry-pick nix-community/harmonia#293
Date: Sat, 30 Mar 2024 21:32:43 +0000
Message-ID: <300325.patch.d5109cb5b98a@nixpkgs.nixlore.dev>
In-Reply-To: <300325@nixpkgs.nixlore.dev>
References: <300325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300325/commits/d5109cb5b98a89cdd15818ead0f52369b98fb991
X-GitHub-Login: florentinl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cherry-picks https://github.com/nix-community/harmonia/pull/293 into 0.7.3.
We can't bump to Harmonia 0.7.5 in release-23.11 as it brings a
libnixstore bump with backwards-incompatible changes (for a new Nix
version that's not available in 23.11).
---
 pkgs/tools/package-management/harmonia/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/tools/package-management/harmonia/default.nix b/pkgs/tools/package-management/harmonia/default.nix
index fd1ce1063245..ad436e55351e 100644
--- a/pkgs/tools/package-management/harmonia/default.nix
+++ b/pkgs/tools/package-management/harmonia/default.nix
@@ -1,6 +1,7 @@
 { lib
 , boost
 , fetchFromGitHub
+, fetchpatch
 , libsodium
 , nix
 , pkg-config
@@ -20,6 +21,16 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-XtnK54HvZMKZGSCrVD0FO5PQLMo3Vkj8ezUlsfqStq0=";
   };
 
+  patches = [
+    # Cherry-pick of https://github.com/nix-community/harmonia/pull/293 into 0.7.3
+    # We can't bump to 0.7.5 in release-23.11 as it brings a libnixstore bump
+    # with backwards-incompatible changes (for a new Nix version).
+    (fetchpatch {
+      url = "https://github.com/nix-community/harmonia/pull/293/commits/3232511db91b7dce97172a8b018f0056585890f5.patch";
+      hash = "sha256-BQ2eJkPTKnwa62dqy6qe7Jq+wJ2Ds5VhT5ST/xVlHiQ=";
+    })
+  ];
+
   cargoHash = "sha256-oQVHrfNPhslYk6APB/bhW+h+vk/gNTW/ZypoGGb5zPk=";
 
   nativeBuildInputs = [
