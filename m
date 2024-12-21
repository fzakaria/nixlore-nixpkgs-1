From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rotonda: 0.1.0 -> 0.2.1
Date: Sat, 21 Dec 2024 05:30:12 +0000
Message-ID: <367010.patch.e88c19c65ac4@nixpkgs.nixlore.dev>
In-Reply-To: <367010@nixpkgs.nixlore.dev>
References: <367010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367010/commits/e88c19c65ac4c6112e8075dff55d5c5d05fea9a5
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rotonda/package.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ro/rotonda/package.nix b/pkgs/by-name/ro/rotonda/package.nix
index 9c3bc5805c98..b5b6af2b74a6 100644
--- a/pkgs/by-name/ro/rotonda/package.nix
+++ b/pkgs/by-name/ro/rotonda/package.nix
@@ -2,27 +2,33 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "rotonda";
-  version = "0.1.0";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "NLnetLabs";
     repo = "rotonda";
-    rev = "v${version}";
-    hash = "sha256-bhuVzoEgDrfj4z2rfD+2agkXKNLZXN/MA+AxmEaeuLk=";
+    tag = "v${version}";
+    hash = "sha256-V/vHWscrajdjOtnfNs3tvGKC1WDNnUQlzHCEDGnjAuc=";
   };
 
-  cargoHash = "sha256-0i1dFMPNUAMgTdZ+f9fg0DvvhkpCmlPOjYoyFvHT4v4=";
+  doCheck = false;
+  # Test can't be compiled
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  cargoHash = "sha256-/9ge2FcCc1t2MP32juMa7yHyeOqhk9e5b5LEgjKryYc=";
+
+  meta = {
     description = "Rotonda - composable, programmable BGP Engine";
     homepage = "https://github.com/NLnetLabs/rotonda";
-    changelog = "https://github.com/NLnetLabs/rotonda/blob/${src.rev}/Changelog.md";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ _0x4A6F ];
+    changelog = "https://github.com/NLnetLabs/rotonda/blob/refs/tags/${src.tag}/Changelog.md";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ _0x4A6F ];
     mainProgram = "rotonda";
   };
 }
