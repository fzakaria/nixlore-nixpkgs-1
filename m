From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests.splicing: Add
Date: Thu, 16 Nov 2023 03:31:44 +0000
Message-ID: <267792.patch.9cabce49ce11@nixpkgs.nixlore.dev>
In-Reply-To: <267792@nixpkgs.nixlore.dev>
References: <267792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267792/commits/9cabce49ce11a473200162446657cc56d7612268
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/default.nix          |  2 ++
 pkgs/test/splicing/default.nix | 41 ++++++++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/test/splicing/default.nix

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index fe6f9eb43852..52e419919ef5 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -146,6 +146,8 @@ with pkgs;
 
   cross = recurseIntoAttrs (callPackage ./cross { });
 
+  splicing = callPackage ./splicing { };
+
   php = recurseIntoAttrs (callPackages ./php { });
 
   pkg-config = recurseIntoAttrs (callPackage ../top-level/pkg-config/tests.nix { }) // {
diff --git a/pkgs/test/splicing/default.nix b/pkgs/test/splicing/default.nix
new file mode 100644
index 000000000000..2889528e954b
--- /dev/null
+++ b/pkgs/test/splicing/default.nix
@@ -0,0 +1,41 @@
+{
+  pkgs,
+  stdenvNoCC,
+  lib,
+}:
+let
+  pkgsCross =
+    pkgs.pkgsCross.${
+      if stdenvNoCC.buildPlatform.isAarch64 then "gnu64" else "aarch64-multiplatform"
+    }.__splicedPackages;
+  tests = [
+    ({
+      name = "spliceSingle";
+      expr = (pkgsCross.splice { drv = pkgsCross.zsh; }).__spliced == pkgsCross.zsh.__spliced;
+      expected = true;
+    })
+    ({
+      name = "spliceSingleOverride";
+      expr =
+        (pkgsCross.splice { drv = pkgsCross.zsh.override { pcre2 = pkgsCross.pcre-cpp; }; })
+        == (pkgsCross.zsh.override { pcre2 = pkgsCross.pcre-cpp; });
+      expected = true;
+    })
+  ];
+in
+{
+  test-splicing = stdenvNoCC.mkDerivation {
+    name = "test-splicing";
+    passthru = {
+      inherit tests;
+    };
+    buildCommand =
+      ''
+        touch $out
+      ''
+      + lib.concatMapStringsSep "\n" (
+        t:
+        "([[ ${lib.boolToString t.expr} == ${lib.boolToString t.expected} ]] && echo '${t.name} success') || (echo '${t.name} fail' && exit 1)"
+      ) tests;
+  };
+}
