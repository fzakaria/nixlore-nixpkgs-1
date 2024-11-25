From: "cloudripper" <70971768+cloudripper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kraft: 0.8.6 -> 0.9.4, add cloudripper as maintainer
Date: Mon, 25 Nov 2024 19:54:44 +0000
Message-ID: <359088.patch.f9afd9e5f3b7@nixpkgs.nixlore.dev>
In-Reply-To: <359088@nixpkgs.nixlore.dev>
References: <359088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359088/commits/f9afd9e5f3b7b31cc354e7853e86e98d0ead2b2c
X-GitHub-Login: cloudripper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/kr/kraft/package.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/kr/kraft/package.nix | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/kr/kraft/package.nix b/pkgs/by-name/kr/kraft/package.nix
index a20f44bc9d88..fd2c44c18be9 100644
--- a/pkgs/by-name/kr/kraft/package.nix
+++ b/pkgs/by-name/kr/kraft/package.nix
@@ -1,21 +1,35 @@
 { lib
+, stdenv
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
+    gpgme
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    btrfs-progs
+  ];
+
+  vendorHash = "sha256-uyoIlNhgL684f+3+I4CFc+iuMRdI5WAUr7dWr0Bt6bA=";
 
   ldflags = [
     "-s"
@@ -35,7 +49,7 @@ buildGoModule rec {
     description = "Build and use highly customized and ultra-lightweight unikernel VMs";
     homepage = "https://github.com/unikraft/kraftkit";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = with lib.maintainers; [ dit7ya cloudripper ];
     mainProgram = "kraft";
   };
 }
