From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] opengist: use writableTmpDirAsHomeHook
Date: Fri, 11 Apr 2025 15:25:28 +0000
Message-ID: <397960.patch.de907f6059c4@nixpkgs.nixlore.dev>
In-Reply-To: <397960@nixpkgs.nixlore.dev>
References: <397960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397960/commits/de907f6059c47a1d255f38f6d22cb406f0031040
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opengist/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
index 9ab36bc952d7..3d3b5c2477b0 100644
--- a/pkgs/by-name/op/opengist/package.nix
+++ b/pkgs/by-name/op/opengist/package.nix
@@ -7,6 +7,7 @@
   moreutils,
   jq,
   git,
+  writableTmpDirAsHomeHook,
 }:
 let
   # finalAttrs when 🥺 (buildGoModule does not support them)
@@ -52,16 +53,11 @@ buildGoModule {
     "-X github.com/thomiceli/opengist/internal/config.OpengistVersion=v${version}"
   ];
 
-  # required for tests
   nativeCheckInputs = [
     git
+    writableTmpDirAsHomeHook
   ];
 
-  # required for tests to not try to write into $HOME and fail
-  preCheck = ''
-    export OG_OPENGIST_HOME=$(mktemp -d)
-  '';
-
   doCheck = !stdenv.hostPlatform.isDarwin;
 
   checkPhase = ''
