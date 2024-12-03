From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nbtscanner: refactor
Date: Tue, 03 Dec 2024 10:07:17 +0000
Message-ID: <361407.patch.d1100914878d@nixpkgs.nixlore.dev>
In-Reply-To: <361407@nixpkgs.nixlore.dev>
References: <361407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361407/commits/d1100914878d19696e323b4d35cbb0aae862df5f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
---
 pkgs/tools/security/nbtscanner/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/nbtscanner/default.nix b/pkgs/tools/security/nbtscanner/default.nix
index ec6d9a1d661b..82a9c1796f6c 100644
--- a/pkgs/tools/security/nbtscanner/default.nix
+++ b/pkgs/tools/security/nbtscanner/default.nix
@@ -11,8 +11,8 @@ rustPlatform.buildRustPackage rec {
 
   src = fetchFromGitHub {
     owner = "jonkgrimes";
-    repo = pname;
-    rev = version;
+    repo = "nbtscanner";
+    rev = "refs/tags/${version}";
     hash = "sha256-lnTTutOc829COwfNhBkSK8UpiNnGsm7Da53b+eSBt1Q=";
   };
 
@@ -26,9 +26,10 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     description = "NetBIOS scanner written in Rust";
-    mainProgram = "nbtscanner";
     homepage = "https://github.com/jonkgrimes/nbtscanner";
-    license = with licenses; [ mit ];
+    changelog = "https://github.com/jonkgrimes/nbtscanner/releases/tag/${version}";
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "nbtscanner";
   };
 }
