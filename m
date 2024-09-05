From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-es: fix missing node_modules directories
Date: Thu, 05 Sep 2024 16:25:53 +0000
Message-ID: <339841.patch.f6f4fc200d5a@nixpkgs.nixlore.dev>
In-Reply-To: <339841@nixpkgs.nixlore.dev>
References: <339841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339841/commits/f6f4fc200d5a239563987b9eca98b6578f755d63
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This workaround won't be needed anymore once #333759 is merged, which
fixes the node_modules copying behavior in npm-install-hooks.
---
 pkgs/by-name/pr/protoc-gen-es/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pr/protoc-gen-es/package.nix b/pkgs/by-name/pr/protoc-gen-es/package.nix
index fe36c239a8a7..ada1eca94b36 100644
--- a/pkgs/by-name/pr/protoc-gen-es/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-es/package.nix
@@ -29,6 +29,13 @@ buildNpmPackage rec {
     npm run --workspace=packages/protoplugin build
   '';
 
+  # copy npm workspace modules while properly resolving symlinks
+  # TODO: workaround can be removed once this is merged: https://github.com/NixOS/nixpkgs/pull/333759
+  postInstall = ''
+    rm -rf $out/lib/node_modules/protobuf-es/node_modules/@bufbuild
+    cp -rL node_modules/@bufbuild $out/lib/node_modules/protobuf-es/node_modules/
+  '';
+
   passthru.updateScript = ./update.sh;
 
   meta = with lib; {
