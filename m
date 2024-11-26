From: "cloudripper" <70971768+cloudripper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kraft: 0.8.6 -> 0.9.4, add cloudripper as maintainer
Date: Tue, 26 Nov 2024 15:40:16 +0000
Message-ID: <359319.patch.5955fc225293@nixpkgs.nixlore.dev>
In-Reply-To: <359319@nixpkgs.nixlore.dev>
References: <359319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359319/commits/5955fc225293a507a793a82bf56e451847d3f642
X-GitHub-Login: cloudripper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/kr/kraft/package.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

Update pkgs/by-name/kr/kraft/package.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

Update pkgs/by-name/kr/kraft/package.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

Update package.nix
---
 pkgs/by-name/kr/kraft/package.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/kr/kraft/package.nix b/pkgs/by-name/kr/kraft/package.nix
index a20f44bc9d88..27d5304e2f73 100644
--- a/pkgs/by-name/kr/kraft/package.nix
+++ b/pkgs/by-name/kr/kraft/package.nix
@@ -1,21 +1,34 @@
-{ lib
+{
+  lib
 , buildGoModule
 , fetchFromGitHub
+, pkg-config
+, btrfs-progs
+, gpgme
 , nix-update-script
 }:
 
 buildGoModule rec {
   pname = "kraftkit";
-  version = "0.8.6";
+  version = "0.9.4";
 
   src = fetchFromGitHub {
     owner = "unikraft";
     repo = "kraftkit";
     rev = "v${version}";
-    hash = "sha256-lBvDKO2+MTSrmQM7szg5yulUi5OZKv7qKNQ75PIZgDo=";
+    hash = "sha256-4+3yMx/Vf4aZKC5GRhnAeH4oaJ0Rbz8oXptMtPV+5tA=";
   };
 
-  vendorHash = "sha256-JSE4k/JgWvYCfTUuf2pj4XCcdJ9+j7fY9aAiCipapIk=";
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    btrfs-progs
+    gpgme
+  ];
+
+  vendorHash = "sha256-uyoIlNhgL684f+3+I4CFc+iuMRdI5WAUr7dWr0Bt6bA=";
 
   ldflags = [
     "-s"
@@ -35,7 +48,7 @@ buildGoModule rec {
     description = "Build and use highly customized and ultra-lightweight unikernel VMs";
     homepage = "https://github.com/unikraft/kraftkit";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = with lib.maintainers; [ dit7ya cloudripper ];
     mainProgram = "kraft";
   };
 }
