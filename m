From: "Erik Giorgis" <erik.giorgis@richfox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] coredns: sort externalPlugins by descending priority
Date: Wed, 04 Dec 2024 17:40:21 +0000
Message-ID: <361821.patch.31bb2b619061@nixpkgs.nixlore.dev>
In-Reply-To: <361821@nixpkgs.nixlore.dev>
References: <361821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361821/commits/31bb2b619061646eb7f676ca9fa632930467d3f8
X-GitHub-Login: threddast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this keeps the absolute line number even when inserting multiple plugins
---
 pkgs/by-name/co/coredns/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index 51f8777b3589..7af619b7f5db 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -10,7 +10,10 @@
 
 let
   attrsToPlugins = attrs:
-    builtins.map ({name, repo, version, priority ? 1}: "${toString priority}i${name}:${repo}") attrs;
+    let
+        sortedAttrs = lib.sort (a: b: (a.priority or 1) > (b.priority or 1)) attrs;
+    in
+        builtins.map ({name, repo, version, priority ? 1}: "${toString priority}i${name}:${repo}") sortedAttrs;
   attrsToSources = attrs:
     builtins.map ({name, repo, version, priority ? 1}: "${repo}@${version}") attrs;
 in buildGoModule rec {
