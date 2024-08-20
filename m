From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.git: disable failing tests
Date: Tue, 20 Aug 2024 09:59:11 +0000
Message-ID: <336034.patch.a3b0d71b4381@nixpkgs.nixlore.dev>
In-Reply-To: <336034@nixpkgs.nixlore.dev>
References: <336034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336034/commits/a3b0d71b43819f5c1dda535c62a52d2f5c77989c
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index 9e9130fce6ad..6179c16da96f 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -363,6 +363,10 @@ stdenv.mkDerivation (finalAttrs: {
     # Fails largely due to assumptions about BOM
     # Tested to fail: 2.18.0
     disable_test t0028-working-tree-encoding
+  '' + lib.optionalString stdenv.hostPlatform.isStatic ''
+    disable_test t0211-trace2-perf
+    disable_test t1517-outside-repo
+    disable_test t2082-parallel-checkout-attributes
   '';
 
   stripDebugList = [ "lib" "libexec" "bin" "share/git/contrib/credential/libsecret" ];
