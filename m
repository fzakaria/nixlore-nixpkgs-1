From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-alertmanager-receiver: 2025.2.19 -> 2025.3.5
Date: Sun, 09 Mar 2025 16:26:50 +0000
Message-ID: <388464.patch.44575d1660b6@nixpkgs.nixlore.dev>
In-Reply-To: <388464@nixpkgs.nixlore.dev>
References: <388464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388464/commits/44575d1660b60a27f4229467c27637fe27db09e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../matrix-alertmanager-receiver/package.nix  | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix b/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix
index 64ab8f0e2c99..b6f0e14b0986 100644
--- a/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix
+++ b/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix
@@ -1,34 +1,27 @@
 {
   lib,
-  buildGoModule,
+  buildGo124Module,
   fetchFromGitHub,
-  go_1_24,
-  pkg-config,
   nix-update-script,
 }:
 
-buildGoModule.override { go = go_1_24; } rec {
+buildGo124Module rec {
   pname = "matrix-alertmanager-receiver";
-  version = "2025.2.19";
+  version = "2025.3.5";
 
   src = fetchFromGitHub {
     owner = "metio";
     repo = "matrix-alertmanager-receiver";
     tag = version;
-    hash = "sha256-mzWxAR82tD5zbviAjRFyBLZSpaETti85kzolWRmhx1o=";
+    hash = "sha256-psA+tgykqnwB6Y1oQqqEQGNP4wLnEcelHF3dKFqKHtg=";
   };
 
-  vendorHash = "sha256-lRZGnkcdQtU9ecM6ezm97YtMzC/65yEgzJ99iKWY4QY=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  env.CGO_ENABLED = "0";
+  vendorHash = "sha256-KsrDnnsLJV5bLVKeC3ytKdBCsEBWEbs9AciUjItwDwo=";
 
   ldflags = [
     "-s"
     "-w"
+    "-X main.matrixAlertmanagerReceiverVersion=${version}"
   ];
 
   passthru = {
