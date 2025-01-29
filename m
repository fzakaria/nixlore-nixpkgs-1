From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/types: deprecate types.submoduleWith in favor of types.moduleWith
Date: Wed, 29 Jan 2025 10:14:38 +0000
Message-ID: <377718.patch.2ed73448995b@nixpkgs.nixlore.dev>
In-Reply-To: <377718@nixpkgs.nixlore.dev>
References: <377718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377718/commits/2ed73448995bc0f2605399efa18e3a0e845d5ad9
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 9a7c47e6dc8c..8997fd7b91ee 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -914,7 +914,8 @@ rec {
         in mergedOption.type;
     };
 
-    submoduleWith =
+    submoduleWith = deprecated "lib.types.submoduleWith is deprecated, use types.moduleWith instead." moduleWith;
+    moduleWith =
       { modules
       , specialArgs ? {}
       , shorthandOnlyDefinesConfig ? false
