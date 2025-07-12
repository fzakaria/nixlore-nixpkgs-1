From: "connerohnesorge" <conneroisu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccusage: init at 15.3.1
Date: Sat, 12 Jul 2025 00:58:24 +0000
Message-ID: <424476.patch.f6f7ec485ba6@nixpkgs.nixlore.dev>
In-Reply-To: <424476@nixpkgs.nixlore.dev>
References: <424476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424476/commits/f6f7ec485ba6c47afc091563823bf66baa6e71c9
X-GitHub-Login: connerohnesorge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤖 Generated with [Claude Code](https://claude.ai/code)

Co-Authored-By: Claude <noreply@anthropic.com>
---
 pkgs/by-name/cc/ccusage/README.md   |  51 ++++++++++++
 pkgs/by-name/cc/ccusage/package.nix | 116 ++++++++++++++++++++++++++++
 2 files changed, 167 insertions(+)
 create mode 100644 pkgs/by-name/cc/ccusage/README.md
 create mode 100644 pkgs/by-name/cc/ccusage/package.nix

diff --git a/pkgs/by-name/cc/ccusage/README.md b/pkgs/by-name/cc/ccusage/README.md
new file mode 100644
index 000000000000..97e028ee0ad0
--- /dev/null
+++ b/pkgs/by-name/cc/ccusage/README.md
@@ -0,0 +1,51 @@
+# ccusage Package for nixpkgs
+
+This directory contains the nixpkgs package definition for `ccusage`, a CLI tool for analyzing Claude Code token usage and costs.
+
+## Package Structure
+
+- `package.nix` - Main package definition following nixpkgs best practices
+- `README.md` - This documentation file
+
+## Build Process
+
+The package uses `stdenv.mkDerivation` with the following key features:
+
+1. **Dependency Management**: Uses npm install during build phase to handle dependencies (upstream uses bun.lock)
+2. **Clean Patches**: Safely removes problematic workspace references and git hooks that interfere with the build
+3. **Build Configuration**: Uses TypeScript compilation via `tsdown` to generate distribution files
+4. **Runtime Dependencies**: Includes Node.js as a build input for CLI functionality
+
+## Upstream Information
+
+- **Repository**: https://github.com/ryoppippi/ccusage
+- **License**: MIT
+- **Language**: TypeScript (builds to JavaScript with tsdown)
+- **Package Manager**: Bun (uses npm during nixpkgs build process)
+
+## Maintenance
+
+The package includes automated update scripts and version testing to ensure it stays current with upstream releases.
+
+## Testing
+
+Run the following to test the package:
+
+```bash
+# Build the package
+nix-build -A ccusage
+
+# Test version output
+nix-shell -p ccusage --run "ccusage --version"
+```
+
+## Contributing
+
+When updating this package:
+
+1. Update the version in `package.nix`
+2. Update the source hash
+3. Test the build process to ensure dependencies resolve correctly
+4. Verify the TypeScript compilation works with any upstream changes
+
+For major version updates, review the upstream changes for any new dependencies or build requirements.
diff --git a/pkgs/by-name/cc/ccusage/package.nix b/pkgs/by-name/cc/ccusage/package.nix
new file mode 100644
index 000000000000..f3cb7dce45fb
--- /dev/null
+++ b/pkgs/by-name/cc/ccusage/package.nix
@@ -0,0 +1,116 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs,
+  testers,
+  ccusage,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ccusage";
+  version = "15.3.1";
+
+  src = fetchFromGitHub {
+    owner = "ryoppippi";
+    repo = "ccusage";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3FAW0R6Q0Uw9fn5c4Z+H3jnC5xLtatOz5l/FbHm/258=";
+  };
+
+  nativeBuildInputs = [ nodejs ];
+  buildInputs = [ nodejs ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    export HOME=$TMPDIR
+    export npm_config_cache=$TMPDIR/.npm
+    export npm_config_fund=false
+    export npm_config_audit=false
+
+    # Remove problematic workspace references
+    substituteInPlace package.json \
+      --replace-fail $'\t\t"docs"' ""
+
+    # Remove git hooks that interfere with the build process
+    substituteInPlace package.json \
+      --replace-fail '"simple-git-hooks": "^2.13.0",' "" \
+      --replace-fail '"lint-staged": "^16.1.2",' "" \
+      --replace-fail '"prepare": "simple-git-hooks",' ""
+
+    # Clean up git hooks configuration sections
+    sed -i '/"simple-git-hooks"/,/},/d' package.json
+    sed -i '/"lint-staged"/,/},/d' package.json
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Install dependencies
+    npm install --ignore-scripts
+
+    # Build the project
+    npm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out/bin $out/lib/node_modules/ccusage
+
+        # Copy built files and essential package files
+        cp -r dist $out/lib/node_modules/ccusage/
+        cp package.json $out/lib/node_modules/ccusage/
+
+        # Create executable wrapper
+        cat > $out/bin/ccusage << 'EOF'
+    #!/usr/bin/env node
+    require('$out/lib/node_modules/ccusage/dist/index.js');
+    EOF
+
+        chmod +x $out/bin/ccusage
+
+        runHook postInstall
+  '';
+
+  passthru = {
+    tests.version = testers.testVersion {
+      package = ccusage;
+      command = "ccusage --version";
+    };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^v(\\d+\\.\\d+\\.\\d+)$"
+      ];
+    };
+  };
+
+  meta = {
+    description = "CLI tool for analyzing Claude Code token usage and costs from local JSONL files";
+    longDescription = ''
+      ccusage is a fast and informative CLI tool that analyzes Claude Code usage data
+      from local JSONL files. It provides detailed reports on token consumption, costs,
+      and usage patterns with support for daily, monthly, and session-based analysis.
+
+      Features include:
+      - Token usage analysis with cost calculations
+      - Multiple report formats (daily, monthly, session-based, billing blocks)
+      - JSON and table output formats
+      - Live monitoring capabilities
+      - Model Context Protocol (MCP) server integration
+    '';
+    homepage = "https://github.com/ryoppippi/ccusage";
+    changelog = "https://github.com/ryoppippi/ccusage/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ connerohnesorge ];
+    mainProgram = "ccusage";
+    platforms = lib.platforms.unix;
+  };
+})
