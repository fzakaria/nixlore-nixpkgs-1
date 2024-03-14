From: "binarycat" <binarycat@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: make meta.position overridable
Date: Thu, 14 Mar 2024 20:44:48 +0000
Message-ID: <295973.patch.8f28ca6850df@nixpkgs.nixlore.dev>
In-Reply-To: <295973@nixpkgs.nixlore.dev>
References: <295973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295973/commits/8f28ca6850dfd413252c13894099e7e17d221392
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is done simply by changing the order in which attrsets are merged with //
---
 pkgs/stdenv/generic/check-meta.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 63c853e3dc31..1cb3d3dc2bc6 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -467,11 +467,12 @@ let
         [ (findFirst hasOutput null ([ "bin" "out" ] ++ outputs)) ]
         ++ optional (hasOutput "man") "man";
     }
-    // attrs.meta or { }
     # Fill `meta.position` to identify the source location of the package.
     // optionalAttrs (pos != null) {
       position = pos.file + ":" + toString pos.line;
-    } // {
+    }
+    // attrs.meta or { }
+    // {
       # Expose the result of the checks for everyone to see.
       inherit (validity) unfree broken unsupported insecure;
 
