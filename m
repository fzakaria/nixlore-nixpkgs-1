From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] kanidm-provision: use finalAttrs pattern
Date: Tue, 08 Apr 2025 15:15:16 +0000
Message-ID: <397130.patch.8bffff218c65@nixpkgs.nixlore.dev>
In-Reply-To: <397130@nixpkgs.nixlore.dev>
References: <397130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397130/commits/8bffff218c651afa120c0bb33b7bceebf62f56d8
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanidm-provision/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kanidm-provision/package.nix b/pkgs/by-name/ka/kanidm-provision/package.nix
index 1169e8b9bbeb..0c5c3c91ce98 100644
--- a/pkgs/by-name/ka/kanidm-provision/package.nix
+++ b/pkgs/by-name/ka/kanidm-provision/package.nix
@@ -3,14 +3,15 @@
   rustPlatform,
   fetchFromGitHub,
 }:
-rustPlatform.buildRustPackage rec {
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kanidm-provision";
   version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "oddlama";
     repo = "kanidm-provision";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-pgPjkj0nMb5j3EvyJTTDpfmh0WigAcMzoleF5EOqBAM=";
   };
 
@@ -27,4 +28,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with maintainers; [ oddlama ];
     mainProgram = "kanidm-provision";
   };
-}
+})
