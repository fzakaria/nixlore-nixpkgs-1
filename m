From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] apko: fix go tests
Date: Sat, 05 Oct 2024 13:31:00 +0000
Message-ID: <346667.patch.b4e2028211a7@nixpkgs.nixlore.dev>
In-Reply-To: <346667@nixpkgs.nixlore.dev>
References: <346667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346667/commits/b4e2028211a7de1b3dd2806073e0a706fc96111a
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/apko/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/apko/default.nix b/pkgs/development/tools/apko/default.nix
index 879d88cf0a92..ab67eb3e252d 100644
--- a/pkgs/development/tools/apko/default.nix
+++ b/pkgs/development/tools/apko/default.nix
@@ -41,10 +41,15 @@ buildGoModule rec {
     ldflags+=" -X sigs.k8s.io/release-utils/version.buildDate=$(cat SOURCE_DATE_EPOCH)"
   '';
 
-  checkFlags = [
-    # fails to run on read-only filesystem
-    "-skip=(TestPublish|TestBuild|TestTarFS)"
-  ];
+  preCheck = ''
+    # some tests require a writable HOME
+    export HOME=$(mktemp -d)
+
+    # some test data include SOURCE_DATE_EPOCH (which is different from our default)
+    # and the default version info which we get by unsetting our ldflags
+    export SOURCE_DATE_EPOCH=0
+    ldflags=
+  '';
 
   postInstall = ''
     installShellCompletion --cmd apko \
