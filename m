From: "binarycat" <binarycat@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv: make meta.position overridable
Date: Tue, 26 Nov 2024 05:28:49 +0000
Message-ID: <359191.patch.9d2645d3404a@nixpkgs.nixlore.dev>
In-Reply-To: <359191@nixpkgs.nixlore.dev>
References: <359191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359191/commits/9d2645d3404a0534f5d82cd341754a49d260841f
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is done simply by changing the order in which attrsets are merged with //
---
 pkgs/stdenv/generic/check-meta.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 502343f01fb3..41a4371f7261 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -481,11 +481,12 @@ let
         ]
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
       unfree = hasUnfreeLicense attrs;
       broken = isMarkedBroken attrs;
