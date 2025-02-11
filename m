From: "m1dugh" <romain.le-miere@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re-flex_3: inits at version 3.2.11
Date: Tue, 11 Feb 2025 14:35:03 +0000
Message-ID: <381176.patch.76d78dc988b9@nixpkgs.nixlore.dev>
In-Reply-To: <381176@nixpkgs.nixlore.dev>
References: <381176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381176/commits/76d78dc988b9a386871e9e2964c9fe1bcd846912
X-GitHub-Login: m1dugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/re-flex_3/package.nix | 54 +++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/re/re-flex_3/package.nix

diff --git a/pkgs/by-name/re/re-flex_3/package.nix b/pkgs/by-name/re/re-flex_3/package.nix
new file mode 100644
index 000000000000..13a1881d10fe
--- /dev/null
+++ b/pkgs/by-name/re/re-flex_3/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "reflex";
+  version = "3.2.11";
+
+  src = fetchFromGitHub {
+    owner = "Genivia";
+    repo = "RE-flex";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZVa5C1JNmkzz2NhvQEhdVAmT2tBi/PfCEHtWQ/jxf2w=";
+  };
+
+  enableParallelBuilding = true;
+
+  outputs = [
+    "out"
+    "bin"
+    "dev"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  doInstallCheck = true;
+
+  versionCheckProgram = "${placeholder "bin"}/bin/reflex";
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = ''
+      High-performance C++ regex library and lexical analyzer generator with Unicode support
+    '';
+    longDescription = ''
+      High-performance C++ regex library and lexical analyzer generator with Unicode support.
+      Extends Flex++ with Unicode support, indent/dedent anchors, lazy quantifiers, functions for lex and syntax error reporting and more.
+      Seamlessly integrates with Bison and other parsers.
+    '';
+    homepage = "https://www.genivia.com/reflex.html";
+    changelog = "https://github.com/Genivia/RE-flex?tab=readme-ov-file#changelog";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ m1dugh ];
+    mainProgram = "reflex";
+  };
+
+})
