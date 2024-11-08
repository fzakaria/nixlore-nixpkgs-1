From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] restic: disable tests on non-linux
Date: Fri, 08 Nov 2024 20:13:29 +0000
Message-ID: <354582.patch.38a52bbfd430@nixpkgs.nixlore.dev>
In-Reply-To: <354582@nixpkgs.nixlore.dev>
References: <354582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354582/commits/38a52bbfd43066c7cd28ffa4f1e3a8d59c13c3a6
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/restic/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/restic/default.nix b/pkgs/tools/backup/restic/default.nix
index e3c96d10a239..b525d50d7dfe 100644
--- a/pkgs/tools/backup/restic/default.nix
+++ b/pkgs/tools/backup/restic/default.nix
@@ -25,7 +25,9 @@ buildGoModule rec {
 
   nativeCheckInputs = [ python3 ];
 
-  passthru.tests.restic = nixosTests.restic;
+  passthru.tests = lib.optionalAttrs stdenv.isLinux {
+    restic = nixosTests.restic;
+  };
 
   postPatch = ''
     rm cmd/restic/cmd_mount_integration_test.go
