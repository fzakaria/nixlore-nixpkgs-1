From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lib/systems: inherit from lib.systems.inspect.predicates in lib/systems/parse.nix
Date: Tue, 12 Mar 2024 17:35:49 +0000
Message-ID: <295374.patch.07d3270dbccf@nixpkgs.nixlore.dev>
In-Reply-To: <295374@nixpkgs.nixlore.dev>
References: <295374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295374/commits/07d3270dbccfc520cc4ffc85e8dee5efe2fe1676
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/parse.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 7161b30dc571..9721024e700a 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -19,9 +19,16 @@ with lib.lists;
 with lib.types;
 with lib.attrsets;
 with lib.strings;
-with lib.systems.inspect.predicates;
 
 let
+  inherit (lib.systems.inspect.predicates)
+    isAarch32
+    isBigEndian
+    isDarwin
+    isLinux
+    isPower64
+    isWindows
+    ;
   inherit (lib.options) mergeOneOption;
 
   setTypes = type:
