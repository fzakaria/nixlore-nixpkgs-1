From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: add tags to go check
Date: Thu, 06 Mar 2025 21:59:12 +0000
Message-ID: <387742.patch.b3d03dd4f1f9@nixpkgs.nixlore.dev>
In-Reply-To: <387742@nixpkgs.nixlore.dev>
References: <387742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387742/commits/b3d03dd4f1f9567316399d9923a2d67fe05701f3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/module.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 5c9b7a84f8a3..e3f97e2cc2fa 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -366,8 +366,11 @@ lib.extendMkDerivation {
           # We do not set trimpath for tests, in case they reference test assets
           export GOFLAGS=''${GOFLAGS//-trimpath/}
 
+          declare -a flags
+          flags+=(''${tags:+-tags=$(concatStringsSep "," tags)})
+
           for pkg in $(getGoDirs test); do
-            buildGoDir test "$pkg"
+            buildGoDir test "''${flags[@]}" "$pkg"
           done
 
           runHook postCheck
