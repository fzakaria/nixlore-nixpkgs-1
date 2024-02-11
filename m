From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] gitea: prevent unauthorized access to containers from public repos if REQUIRE_SIGNIN_VIEW is set
Date: Sun, 11 Feb 2024 16:54:24 +0000
Message-ID: <288078.patch.b1a29ef525a2@nixpkgs.nixlore.dev>
In-Reply-To: <288078@nixpkgs.nixlore.dev>
References: <288078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288078/commits/b1a29ef525a2e1ffd5555ebbf5b062001e2fc449
X-GitHub-Login: Wint3rmute
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue got fixed in 1.21, but we still have 1.20 on 23.11.
See https://github.com/go-gitea/gitea/issues/28875 / https://github.com/go-gitea/gitea/issues/28875
---
 pkgs/applications/version-management/gitea/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/version-management/gitea/default.nix b/pkgs/applications/version-management/gitea/default.nix
index 868354056896..f3c05bdbeb73 100644
--- a/pkgs/applications/version-management/gitea/default.nix
+++ b/pkgs/applications/version-management/gitea/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , buildGoModule
 , fetchurl
+, fetchpatch
 , makeWrapper
 , git
 , bash
@@ -32,6 +33,11 @@ buildGoModule rec {
 
   patches = [
     ./static-root-path.patch
+    # https://github.com/go-gitea/gitea/pull/28877
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/go-gitea/gitea/pull/28877.patch";
+      hash = "sha256-cThW3EnHR695thajbnmfNziVB/iBP9OPeDgWbszYIeg=";
+    })
   ];
 
   postPatch = ''
