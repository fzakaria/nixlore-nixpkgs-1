From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writeClosure: add paths pre-instantiation processing
Date: Mon, 01 Apr 2024 15:39:23 +0000
Message-ID: <300722.patch.cb4d0c01cbe7@nixpkgs.nixlore.dev>
In-Reply-To: <300722@nixpkgs.nixlore.dev>
References: <300722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300722/commits/cb4d0c01cbe7c570a3d865510e47aa6f05cd0461
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pre-process paths before feeding to `exportReferencesGraph`.
- Remove null.
- Manually string-interpolate for sorting.
- Sort alphabetically to reduce unnecessary rebuilds.
---
 pkgs/build-support/trivial-builders/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index d7438923a54b..bc29c02ff185 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -636,7 +636,13 @@ rec {
     {
       # Get the cleaner exportReferencesGraph interface
       __structuredAttrs = true;
-      exportReferencesGraph.graph = paths;
+      exportReferencesGraph.graph = lib.pipe paths [
+        # Reemove null
+        (lib.remove null)
+        # Sort paths to avoid unnecessary rebuild
+        (map (p: "${p}"))
+        (lib.sort lib.lessThan)
+      ];
       nativeBuildInputs = [ jq ];
     }
     ''
