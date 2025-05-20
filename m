From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librespeed-cli: refactor
Date: Tue, 20 May 2025 06:36:56 +0000
Message-ID: <408956.patch.4082f008ba95@nixpkgs.nixlore.dev>
In-Reply-To: <408956@nixpkgs.nixlore.dev>
References: <408956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408956/commits/4082f008ba95ee73741f2137604b678327ea8104
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b910f2a72f6da1b61aab3d22b5cc6b6d635cd706)
---
 pkgs/by-name/li/librespeed-cli/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librespeed-cli/package.nix b/pkgs/by-name/li/librespeed-cli/package.nix
index 627686d58d1b..d06c44bbc0a2 100644
--- a/pkgs/by-name/li/librespeed-cli/package.nix
+++ b/pkgs/by-name/li/librespeed-cli/package.nix
@@ -11,8 +11,8 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "librespeed";
     repo = "speedtest-cli";
-    rev = "v${version}";
-    sha256 = "sha256-LFGlKYWUaHi/byoRPD6zsdr0U5r0zWxxRa2NJNB2yb8=";
+    tag = "v${version}";
+    hash = "sha256-LFGlKYWUaHi/byoRPD6zsdr0U5r0zWxxRa2NJNB2yb8=";
   };
 
   vendorHash = "sha256-psZyyySpY06J+ji+9uHUtX7Ks1hzZC3zINszYP75NfQ=";
@@ -23,7 +23,8 @@ buildGoModule rec {
   meta = with lib; {
     description = "Command line client for LibreSpeed";
     homepage = "https://github.com/librespeed/speedtest-cli";
-    license = with licenses; [ lgpl3Only ];
+    changelog = "https://github.com/librespeed/speedtest-cli/releases/tag/${src.tag}";
+    license = licenses.lgpl3Only;
     maintainers = with maintainers; [ fab ];
     mainProgram = "speedtest-cli";
   };
