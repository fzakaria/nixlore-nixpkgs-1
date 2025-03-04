From: "Lach" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] types.functionTo: test lib.functionArgs
Date: Tue, 04 Mar 2025 00:57:18 +0000
Message-ID: <386885.patch.9ae49d8206cf@nixpkgs.nixlore.dev>
In-Reply-To: <386885@nixpkgs.nixlore.dev>
References: <386885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386885/commits/9ae49d8206cfa29922acc31a3374b6ba9aed7057
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                           |  1 +
 lib/tests/modules/functionTo/function-args.nix | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 lib/tests/modules/functionTo/function-args.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 1505782547f5..87e15572141c 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -490,6 +490,7 @@ checkConfigOutput '^"b a"$' config.result ./functionTo/list-order.nix
 checkConfigOutput '^"a c"$' config.result ./functionTo/merging-attrs.nix
 checkConfigOutput '^"a bee"$' config.result ./functionTo/submodule-options.nix
 checkConfigOutput '^"fun.<function body>.a fun.<function body>.b"$' config.optionsResult ./functionTo/submodule-options.nix
+checkConfigOutput '^{"a":false,"b":false}$' config.result ./functionTo/function-args.nix
 
 # moduleType
 checkConfigOutput '^"a b"$' config.resultFoo ./declare-variants.nix ./define-variant.nix
diff --git a/lib/tests/modules/functionTo/function-args.nix b/lib/tests/modules/functionTo/function-args.nix
new file mode 100644
index 000000000000..470bc6169a39
--- /dev/null
+++ b/lib/tests/modules/functionTo/function-args.nix
@@ -0,0 +1,18 @@
+{ lib, config, ... }:
+let
+  inherit (lib) types;
+in
+{
+  options = {
+    uniqFun = lib.mkOption {
+      type = types.uniq (types.functionTo types.str);
+    };
+
+    result = lib.mkOption {
+      type = types.unspecified;
+      default = lib.functionArgs config.uniqFun;
+    };
+  };
+
+  config.uniqFun = {a, b}: "";
+}
