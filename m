From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-rotate-key: 1.1.0 -> 1.2.0
Date: Mon, 07 Oct 2024 12:32:09 +0000
Message-ID: <347075.patch.879f5bce7d97@nixpkgs.nixlore.dev>
In-Reply-To: <347075@nixpkgs.nixlore.dev>
References: <347075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347075/commits/879f5bce7d97e271668dffd892d360b3b6ca8076
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/aws-rotate-key/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/aws-rotate-key/default.nix b/pkgs/tools/admin/aws-rotate-key/default.nix
index 298584ce8d24..b2f3a85e439e 100644
--- a/pkgs/tools/admin/aws-rotate-key/default.nix
+++ b/pkgs/tools/admin/aws-rotate-key/default.nix
@@ -2,21 +2,22 @@
 
 buildGoModule rec {
   pname = "aws-rotate-key";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "Fullscreen";
     repo = "aws-rotate-key";
     rev = "v${version}";
-    sha256 = "sha256-PZ7+GC4P4bkT+DWOhW70KkhUCUjn4gIG+OKoOBSc/8c=";
+    sha256 = "sha256-fYpgHHOw0k/8WLGhq+uVOvoF4Wff6wzTXuN8r4D+TmU=";
   };
 
-  vendorHash = "sha256-Asfbv7avT+L8/WNQ6NS7gFcjA9MiTCu5PzsuA/PT6/k=";
+  vendorHash = "sha256-gXtTd7lU9m9rO1w7Fx8o/s45j63h6GtUZrjOzFI4Q/o=";
 
   ldflags = [ "-s" "-w" ];
 
   passthru.tests.version = testers.testVersion {
     package = aws-rotate-key;
+    command = "AWS_SHARED_CREDENTIALS_FILE=/dev/null aws-rotate-key --version";
   };
 
   meta = with lib; {
