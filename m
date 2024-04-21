From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] doc-support/lib-function-docs.nix -> doc-support/generate-function-docs.nix
Date: Sun, 21 Apr 2024 22:01:30 +0000
Message-ID: <305847.patch.94a5dedb4149@nixpkgs.nixlore.dev>
In-Reply-To: <305847@nixpkgs.nixlore.dev>
References: <305847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305847/commits/94a5dedb414967a14e6604b0c5962714298fa8d3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix                            |  2 +-
 doc/doc-support/generate-function-docs.nix | 41 ++++++++++++++++++++++
 doc/doc-support/lib-function-docs.nix      | 41 ----------------------
 3 files changed, 42 insertions(+), 42 deletions(-)
 create mode 100644 doc/doc-support/generate-function-docs.nix
 delete mode 100644 doc/doc-support/lib-function-docs.nix

diff --git a/doc/default.nix b/doc/default.nix
index 76aba1a03eaf..09dd5ca6f608 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -5,7 +5,7 @@ let
 
   common = import ./common.nix;
 
-  lib-docs = import ./doc-support/lib-function-docs.nix {
+  lib-docs = import ./doc-support/generate-function-docs.nix {
     inherit pkgs nixpkgs;
     libsets = [
       { name = "asserts"; description = "assertion functions"; }
diff --git a/doc/doc-support/generate-function-docs.nix b/doc/doc-support/generate-function-docs.nix
new file mode 100644
index 000000000000..5faa99b3e89e
--- /dev/null
+++ b/doc/doc-support/generate-function-docs.nix
@@ -0,0 +1,41 @@
+# Generates the documentation for library functions via nixdoc.
+
+{ pkgs, nixpkgs, libsets }:
+
+with pkgs;
+
+let
+  locationsJSON = import ./lib-function-locations.nix { inherit pkgs nixpkgs libsets; };
+in
+stdenv.mkDerivation {
+  name = "nixpkgs-lib-docs";
+  src = ../../lib;
+
+  buildInputs = [ nixdoc ];
+  installPhase = ''
+    function docgen {
+      name=$1
+      baseName=$2
+      description=$3
+      # TODO: wrap lib.$name in <literal>, make nixdoc not escape it
+      if [[ -e "../lib/$baseName.nix" ]]; then
+        nixdoc -c "$name" -d "lib.$name: $description" -l ${locationsJSON} -f "$baseName.nix" > "$out/$name.md"
+      else
+        nixdoc -c "$name" -d "lib.$name: $description" -l ${locationsJSON} -f "$baseName/default.nix" > "$out/$name.md"
+      fi
+      echo "$out/$name.md" >> "$out/index.md"
+    }
+
+    mkdir -p "$out"
+
+    cat > "$out/index.md" << 'EOF'
+    ```{=include=} sections auto-id-prefix=auto-generated
+    EOF
+
+    ${lib.concatMapStrings ({ name, baseName ? name, description }: ''
+      docgen ${name} ${baseName} ${lib.escapeShellArg description}
+    '') libsets}
+
+    echo '```' >> "$out/index.md"
+  '';
+}
diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
deleted file mode 100644
index 5faa99b3e89e..000000000000
--- a/doc/doc-support/lib-function-docs.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-# Generates the documentation for library functions via nixdoc.
-
-{ pkgs, nixpkgs, libsets }:
-
-with pkgs;
-
-let
-  locationsJSON = import ./lib-function-locations.nix { inherit pkgs nixpkgs libsets; };
-in
-stdenv.mkDerivation {
-  name = "nixpkgs-lib-docs";
-  src = ../../lib;
-
-  buildInputs = [ nixdoc ];
-  installPhase = ''
-    function docgen {
-      name=$1
-      baseName=$2
-      description=$3
-      # TODO: wrap lib.$name in <literal>, make nixdoc not escape it
-      if [[ -e "../lib/$baseName.nix" ]]; then
-        nixdoc -c "$name" -d "lib.$name: $description" -l ${locationsJSON} -f "$baseName.nix" > "$out/$name.md"
-      else
-        nixdoc -c "$name" -d "lib.$name: $description" -l ${locationsJSON} -f "$baseName/default.nix" > "$out/$name.md"
-      fi
-      echo "$out/$name.md" >> "$out/index.md"
-    }
-
-    mkdir -p "$out"
-
-    cat > "$out/index.md" << 'EOF'
-    ```{=include=} sections auto-id-prefix=auto-generated
-    EOF
-
-    ${lib.concatMapStrings ({ name, baseName ? name, description }: ''
-      docgen ${name} ${baseName} ${lib.escapeShellArg description}
-    '') libsets}
-
-    echo '```' >> "$out/index.md"
-  '';
-}
