From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: add fhs passthru
Date: Thu, 05 Sep 2024 16:49:34 +0000
Message-ID: <339852.patch.992bcdbecaf9@nixpkgs.nixlore.dev>
In-Reply-To: <339852@nixpkgs.nixlore.dev>
References: <339852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339852/commits/992bcdbecaf9036981d395266bd51ad7ab3565bc
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-editor/package.nix | 49 ++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index f999227661c8..def65b1b0de2 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -30,12 +30,59 @@
   cargo-about,
   testers,
   zed-editor,
+  buildFHSEnv,
 
   withGLES ? false,
 }:
 
 assert withGLES -> stdenv.isLinux;
 
+let
+  executableName = "zed";
+  # Based on vscode.fhs
+  # Zed allows for users to download and use extensions
+  # which often include the usage of pre-built binaries.
+  # See #309662
+  #
+  # buildFHSEnv allows for users to use the existing Zed
+  # extension tooling without significant pain.
+  fhs =
+    {
+      additionalPkgs ? pkgs: [ ],
+    }:
+    buildFHSEnv {
+      # also determines the name of the wrapped command
+      name = executableName;
+
+      # additional libraries which are commonly needed for extensions
+      targetPkgs =
+        pkgs:
+        (with pkgs; [
+          # ld-linux-x86-64-linux.so.2 and others
+          glibc
+        ])
+        ++ additionalPkgs pkgs;
+
+      # symlink shared assets, including icons and desktop entries
+      extraInstallCommands = ''
+        ln -s "${zed-editor}/share" "$out/"
+      '';
+
+      runScript = "${zed-editor}/bin/${executableName}";
+
+      passthru = {
+        inherit executableName;
+        inherit (zed-editor) pname version;
+      };
+
+      meta = zed-editor.meta // {
+        description = ''
+          Wrapped variant of ${zed-editor.pname} which launches in a FHS compatible environment.
+          Should allow for easy usage of extensions without nix-specific modifications.
+        '';
+      };
+    };
+in
 rustPlatform.buildRustPackage rec {
   pname = "zed";
   version = "0.151.1";
@@ -202,6 +249,8 @@ rustPlatform.buildRustPackage rec {
       inherit version;
       package = zed-editor;
     };
+    fhs = fhs { };
+    fhsWithPackages = f: fhs { additionalPkgs = f; };
   };
 
   meta = {
