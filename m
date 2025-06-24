From: "yasunori0418" <yasunori.kirin0418@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ccusage: init at 15.2.0
Date: Tue, 24 Jun 2025 08:26:42 +0000
Message-ID: <419490.patch.7076cdc66a3e@nixpkgs.nixlore.dev>
In-Reply-To: <419490@nixpkgs.nixlore.dev>
References: <419490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419490/commits/7076cdc66a3e6e717cabe69700044eded356a0b9
X-GitHub-Login: yasunori0418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccusage/package-lock.json | 15 +++++
 pkgs/by-name/cc/ccusage/package.nix       | 72 +++++++++++++++++++++++
 2 files changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/cc/ccusage/package-lock.json
 create mode 100644 pkgs/by-name/cc/ccusage/package.nix

diff --git a/pkgs/by-name/cc/ccusage/package-lock.json b/pkgs/by-name/cc/ccusage/package-lock.json
new file mode 100644
index 000000000000..a3166b17bbce
--- /dev/null
+++ b/pkgs/by-name/cc/ccusage/package-lock.json
@@ -0,0 +1,15 @@
+{
+  "name": "ccusage",
+  "version": "15.2.0",
+  "lockfileVersion": 3,
+  "requires": true,
+  "packages": {
+    "": {
+      "name": "ccusage",
+      "version": "15.2.0",
+      "bin": {
+        "ccusage": "dist/index.js"
+      }
+    }
+  }
+}
\ No newline at end of file
diff --git a/pkgs/by-name/cc/ccusage/package.nix b/pkgs/by-name/cc/ccusage/package.nix
new file mode 100644
index 000000000000..95831ac3c90e
--- /dev/null
+++ b/pkgs/by-name/cc/ccusage/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchurl,
+}:
+
+buildNpmPackage rec {
+  pname = "ccusage";
+  version = "15.2.0";
+
+  src = fetchurl {
+    url = "https://registry.npmjs.org/ccusage/-/ccusage-${version}.tgz";
+    hash = "sha256-rMRHWSeGN+xiKp89VF0NiKUWbBxFFWEO3nhSeQlq4DM=";
+  };
+
+  npmDepsHash = "sha256-RScXn3Ry2lVXc57Sj/4OM9h51ddcU/v6cSLi6ecp4r8=";
+  forceEmptyCache = true;
+
+  postPatch = ''
+    cp ${./package-lock.json} package-lock.json
+  '';
+
+  dontNpmBuild = true;
+  dontNpmInstall = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/node_modules/ccusage
+    cp -r * $out/lib/node_modules/ccusage/
+
+    mkdir -p $out/bin
+    ln -s $out/lib/node_modules/ccusage/dist/index.js $out/bin/ccusage
+    chmod +x $out/lib/node_modules/ccusage/dist/index.js
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # Create a temporary mock Claude data directory structure for testing
+    export TMPDIR_CLAUDE=$(mktemp -d)
+    mkdir -p "$TMPDIR_CLAUDE/projects"
+
+    # Set CLAUDE_CONFIG_DIR to point to our mock directory
+    export CLAUDE_CONFIG_DIR="$TMPDIR_CLAUDE"
+
+    # Test that the binary exists and can show help
+    $out/bin/ccusage --help > /dev/null
+    echo "ccusage help command executed successfully"
+
+    # Test version command if available
+    $out/bin/ccusage --version > /dev/null || echo "Version command not available, help test passed"
+
+    # Cleanup temporary directory
+    rm -rf "$TMPDIR_CLAUDE"
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "CLI tool for analyzing Claude Code token usage and costs from local JSONL files";
+    homepage = "https://ccusage.com";
+    changelog = "https://github.com/ryoppippi/ccusage/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yasunori0418 ];
+    mainProgram = "ccusage";
+  };
+}
