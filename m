From: "jose.vazquez" <jose.vazquez@mongodb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix lima vz support by forcing apple SDK 15 usage
Date: Fri, 08 Nov 2024 17:58:09 +0000
Message-ID: <354552.patch.5e8886e38ed1@nixpkgs.nixlore.dev>
In-Reply-To: <354552@nixpkgs.nixlore.dev>
References: <354552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354552/commits/5e8886e38ed12ddaecd5b25aec9b720496af20ad
X-GitHub-Login: josvazg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: jose.vazquez <jose.vazquez@mongodb.com>
---
 pkgs/applications/virtualization/lima/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
index 318d54c77c41..42c1e50ae70b 100644
--- a/pkgs/applications/virtualization/lima/default.nix
+++ b/pkgs/applications/virtualization/lima/default.nix
@@ -7,8 +7,15 @@
 , xcbuild
 , sigtool
 , makeWrapper
+, apple-sdk_15
 }:
 
+let
+  qemuWithAppleSdk = qemu.overrideAttrs (oldAttrs: {
+    nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ apple-sdk_15 ];
+  });
+in
+
 buildGoModule rec {
   pname = "lima";
   version = "0.22.0";
@@ -23,7 +30,7 @@ buildGoModule rec {
   vendorHash = "sha256-P0Qnfu/cqLveAwz9jf/wTXxkoh0jvazlE5C/PcUrWsA=";
 
   nativeBuildInputs = [ makeWrapper installShellFiles ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild.xcrun sigtool ];
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild.xcrun sigtool apple-sdk_15 ];
 
   # clean fails with read only vendor dir
   postPatch = ''
