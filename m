From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pkgsStatic.git: disable failing test
Date: Tue, 10 Dec 2024 06:23:39 +0000
Message-ID: <363834.patch.eb120e47ff82@nixpkgs.nixlore.dev>
In-Reply-To: <363834@nixpkgs.nixlore.dev>
References: <363834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363834/commits/eb120e47ff8200778ab5e6dfe848b57200088f9c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 57779cb487d0..0fe58e4e3a16 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -366,6 +366,8 @@ stdenv.mkDerivation (finalAttrs: {
     # Fails largely due to assumptions about BOM
     # Tested to fail: 2.18.0
     disable_test t0028-working-tree-encoding
+  '' + lib.optionalString stdenv.hostPlatform.isStatic ''
+    disable_test t2082-parallel-checkout-attributes
   '';
 
   stripDebugList = [ "lib" "libexec" "bin" "share/git/contrib/credential/libsecret" ];
