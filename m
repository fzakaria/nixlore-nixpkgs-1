From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] vimUtils: move hooks to new directory
Date: Sun, 23 Mar 2025 18:24:38 +0000
Message-ID: <392471.patch.12baff07e59a@nixpkgs.nixlore.dev>
In-Reply-To: <392471@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471/commits/12baff07e59aec43c9a451e9bd2a9569949ac5eb
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add some organization
---
 .../hooks/neovim-require-check-hook.sh        | 139 ++++++++++++++++++
 .../plugins/hooks/vim-command-check-hook.sh   |  25 ++++
 .../vim/plugins/hooks/vim-gen-doc-hook.sh     |  30 ++++
 .../vim/plugins/neovim-require-check-hook.sh  | 139 ------------------
 .../vim/plugins/vim-command-check-hook.sh     |  25 ----
 .../editors/vim/plugins/vim-gen-doc-hook.sh   |  30 ----
 .../editors/vim/plugins/vim-utils.nix         |   6 +-
 7 files changed, 197 insertions(+), 197 deletions(-)
 create mode 100644 pkgs/applications/editors/vim/plugins/hooks/neovim-require-check-hook.sh
 create mode 100644 pkgs/applications/editors/vim/plugins/hooks/vim-command-check-hook.sh
 create mode 100644 pkgs/applications/editors/vim/plugins/hooks/vim-gen-doc-hook.sh
 delete mode 100644 pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
 delete mode 100644 pkgs/applications/editors/vim/plugins/vim-command-check-hook.sh
 delete mode 100644 pkgs/applications/editors/vim/plugins/vim-gen-doc-hook.sh

diff --git a/pkgs/applications/editors/vim/plugins/hooks/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/hooks/neovim-require-check-hook.sh
new file mode 100644
index 000000000000..9ce476c5f3b6
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/hooks/neovim-require-check-hook.sh
@@ -0,0 +1,139 @@
+#shellcheck shell=bash
+# Setup hook for checking whether Lua imports succeed
+echo "Sourcing neovim-require-check-hook.sh"
+
+# Discover modules automatically if nvimRequireCheck is not set
+discover_modules() {
+    echo "Running module discovery in source directory..."
+
+    # Create unique lists so we can organize later
+    modules=()
+
+    while IFS= read -r lua_file; do
+        # Ignore certain infra directories
+        if [[ "$lua_file" =~ (^|/)(debug|script|scripts|test|tests|spec)(/|$) || "$lua_file" =~ .*\meta.lua ]]; then
+            continue
+        # Ignore optional telescope and lualine modules
+        elif [[ "$lua_file" =~ ^lua/telescope/_extensions/(.+)\.lua || "$lua_file" =~ ^lua/lualine/(.+)\.lua ]]; then
+            continue
+        # Grab main module names
+        elif [[ "$lua_file" =~ ^lua/([^/]+)/init.lua$ ]]; then
+            echo "$lua_file"
+            modules+=("${BASH_REMATCH[1]}")
+        # Check other lua files
+        elif [[ "$lua_file" =~ ^lua/(.*)\.lua$ ]]; then
+            echo "$lua_file"
+            # Replace slashes with dots to form the module name
+            module_name="${BASH_REMATCH[1]//\//.}"
+            modules+=("$module_name")
+        elif [[ "$lua_file" =~ ^([^/.][^/]*)\.lua$ ]]; then
+            echo "$lua_file"
+            modules+=("${BASH_REMATCH[1]}")
+        fi
+    done < <(find "$src" -name '*.lua' | xargs -n 1 realpath --relative-to="$src")
+
+    nvimRequireCheck=("${modules[@]}")
+    echo "Discovered modules: ${nvimRequireCheck[*]}"
+
+    if [ "${#nvimRequireCheck[@]}" -eq 0 ]; then
+        echo "No valid Lua modules found; skipping check"
+        return 1
+    fi
+    return 0
+}
+
+# Run require checks on each module in nvimRequireCheck
+run_require_checks() {
+    echo "Starting require checks"
+    check_passed=false
+    failed_modules=()
+    successful_modules=()
+
+    export HOME="$TMPDIR"
+    local deps="${dependencies[*]}"
+    local nativeCheckInputs="${nativeBuildInputs[*]}"
+    local checkInputs="${buildInputs[*]}"
+    set +e
+    for name in "${nvimRequireCheck[@]}"; do
+        local skip=false
+        for module in "${nvimSkipModule[@]}"; do
+            if [[ "$module" == "$name" ]]; then
+                echo "$name is in list of modules to not check. Skipping..."
+                skip=true
+                break
+            fi
+        done
+
+        if [ "$skip" = false ]; then
+            echo "Attempting to require module: $name"
+            if @nvimBinary@ -es --headless -n -u NONE -i NONE --clean -V1 \
+                --cmd "set rtp+=$out,${deps// /,}" \
+                --cmd "set rtp+=$out,${nativeCheckInputs// /,}" \
+                --cmd "set rtp+=$out,${checkInputs// /,}" \
+                --cmd "lua require('$name')"; then
+                check_passed=true
+                successful_modules+=("$name")
+                echo "Successfully required module: $name"
+            else
+                echo "Failed to require module: $name"
+                failed_modules+=("$name")
+            fi
+        fi
+    done
+    set -e
+}
+
+# Define color codes
+GREEN="\033[0;32m"
+RED="\033[0;31m"
+NC="\033[0m" # No Color
+
+# Print summary of the require checks
+print_summary() {
+    echo -e "\n======================================================"
+    if [[ "$check_passed" == "true" ]]; then
+        echo -e "${GREEN}Require check succeeded for the following modules:${NC}"
+        for module in "${successful_modules[@]}"; do
+            echo -e "  ${GREEN}- $module${NC}"
+        done
+        echo "All lua modules were checked."
+    else
+        echo -e "${RED}No successful require checks.${NC}"
+    fi
+
+    # Print any modules that failed with improved formatting and color
+    if [ "${#failed_modules[@]}" -gt 0 ]; then
+        echo -e "\n${RED}Require check failed for the following modules:${NC}"
+        for module in "${failed_modules[@]}"; do
+            echo -e "  ${RED}- $module${NC}"
+        done
+        echo -e "\n${RED}Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check${NC}"
+    fi
+    echo "======================================================"
+
+    if [ "${#failed_modules[@]}" -gt 0 ]; then
+        return 1
+    fi
+}
+
+# Main entry point: orchestrates discovery, require checks, and summary
+neovimRequireCheckHook() {
+    echo "Executing neovimRequireCheckHook"
+
+    if [ "${nvimRequireCheck[*]}" = "" ]; then
+        echo "nvimRequireCheck is empty; entering discovery mode"
+        # Auto-discovery mode
+        if ! discover_modules; then
+            echo "No modules found during discovery; exiting hook"
+            return
+        fi
+    else
+        echo "nvimRequireCheck is pre-populated; entering manual check mode"
+    fi
+
+    run_require_checks
+    print_summary
+}
+
+echo "Using neovimRequireCheckHook"
+appendToVar preDistPhases neovimRequireCheckHook
diff --git a/pkgs/applications/editors/vim/plugins/hooks/vim-command-check-hook.sh b/pkgs/applications/editors/vim/plugins/hooks/vim-command-check-hook.sh
new file mode 100644
index 000000000000..402910fd0cbd
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/hooks/vim-command-check-hook.sh
@@ -0,0 +1,25 @@
+# Setup hook for checking whether a vim command exists
+echo "Sourcing vim-command-check-hook.sh"
+
+vimCommandCheckHook () {
+    echo "Executing vimCommandCheckHook"
+
+    if [ -n "$vimCommandCheck" ]; then
+        echo "Check whether the following modules can be imported: $vimCommandCheck"
+
+		# editorconfig-checker-disable
+        export HOME="$TMPDIR"
+        @vimBinary@ -es -n -u NONE -i NONE --clean -V1 --cmd "set rtp+=$out" \
+			--cmd "runtime! plugin/*.vim"  <<-EOF
+			if exists(":$vimCommandCheck") == 2
+				cquit 0
+			else
+				cquit 1
+			fi
+			EOF
+    fi
+}
+
+echo "Using vimCommandCheckHook"
+appendToVar preDistPhases vimCommandCheckHook
+
diff --git a/pkgs/applications/editors/vim/plugins/hooks/vim-gen-doc-hook.sh b/pkgs/applications/editors/vim/plugins/hooks/vim-gen-doc-hook.sh
new file mode 100644
index 000000000000..a14d3f0dd08b
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/hooks/vim-gen-doc-hook.sh
@@ -0,0 +1,30 @@
+echo "Sourcing vim-gen-doc-hook"
+
+# the doc folder is copied via the copy_directories entry of the rockspec
+# in the folder gitsigns.nvim-scm-1-rocks/gitsigns.nvim/scm-1
+vimPluginGenTags() {
+    echo "Executing vimPluginGenTags"
+
+    target="$out/@rtpPath@"
+    mkdir -p $out/@rtpPath@
+
+    # build help tags
+    if [ -d "$target/doc" ]; then
+        echo "Building help tags"
+        if ! @vimBinary@ -N -u NONE -i NONE -n -E -s -V1 -c "helptags $target/doc" +quit!; then
+        echo "Failed to build help tags!"
+        exit 1
+        fi
+    else
+        echo "No docs available for $target"
+    fi
+
+    if [ -n "$addonInfo" ]; then
+        echo "$addonInfo" > $target/addon-info.json
+    fi
+
+    echo "Finished executing vimPluginGenTags"
+}
+
+preFixupHooks+=(vimPluginGenTags)
+
diff --git a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh b/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
deleted file mode 100644
index 9ce476c5f3b6..000000000000
--- a/pkgs/applications/editors/vim/plugins/neovim-require-check-hook.sh
+++ /dev/null
@@ -1,139 +0,0 @@
-#shellcheck shell=bash
-# Setup hook for checking whether Lua imports succeed
-echo "Sourcing neovim-require-check-hook.sh"
-
-# Discover modules automatically if nvimRequireCheck is not set
-discover_modules() {
-    echo "Running module discovery in source directory..."
-
-    # Create unique lists so we can organize later
-    modules=()
-
-    while IFS= read -r lua_file; do
-        # Ignore certain infra directories
-        if [[ "$lua_file" =~ (^|/)(debug|script|scripts|test|tests|spec)(/|$) || "$lua_file" =~ .*\meta.lua ]]; then
-            continue
-        # Ignore optional telescope and lualine modules
-        elif [[ "$lua_file" =~ ^lua/telescope/_extensions/(.+)\.lua || "$lua_file" =~ ^lua/lualine/(.+)\.lua ]]; then
-            continue
-        # Grab main module names
-        elif [[ "$lua_file" =~ ^lua/([^/]+)/init.lua$ ]]; then
-            echo "$lua_file"
-            modules+=("${BASH_REMATCH[1]}")
-        # Check other lua files
-        elif [[ "$lua_file" =~ ^lua/(.*)\.lua$ ]]; then
-            echo "$lua_file"
-            # Replace slashes with dots to form the module name
-            module_name="${BASH_REMATCH[1]//\//.}"
-            modules+=("$module_name")
-        elif [[ "$lua_file" =~ ^([^/.][^/]*)\.lua$ ]]; then
-            echo "$lua_file"
-            modules+=("${BASH_REMATCH[1]}")
-        fi
-    done < <(find "$src" -name '*.lua' | xargs -n 1 realpath --relative-to="$src")
-
-    nvimRequireCheck=("${modules[@]}")
-    echo "Discovered modules: ${nvimRequireCheck[*]}"
-
-    if [ "${#nvimRequireCheck[@]}" -eq 0 ]; then
-        echo "No valid Lua modules found; skipping check"
-        return 1
-    fi
-    return 0
-}
-
-# Run require checks on each module in nvimRequireCheck
-run_require_checks() {
-    echo "Starting require checks"
-    check_passed=false
-    failed_modules=()
-    successful_modules=()
-
-    export HOME="$TMPDIR"
-    local deps="${dependencies[*]}"
-    local nativeCheckInputs="${nativeBuildInputs[*]}"
-    local checkInputs="${buildInputs[*]}"
-    set +e
-    for name in "${nvimRequireCheck[@]}"; do
-        local skip=false
-        for module in "${nvimSkipModule[@]}"; do
-            if [[ "$module" == "$name" ]]; then
-                echo "$name is in list of modules to not check. Skipping..."
-                skip=true
-                break
-            fi
-        done
-
-        if [ "$skip" = false ]; then
-            echo "Attempting to require module: $name"
-            if @nvimBinary@ -es --headless -n -u NONE -i NONE --clean -V1 \
-                --cmd "set rtp+=$out,${deps// /,}" \
-                --cmd "set rtp+=$out,${nativeCheckInputs// /,}" \
-                --cmd "set rtp+=$out,${checkInputs// /,}" \
-                --cmd "lua require('$name')"; then
-                check_passed=true
-                successful_modules+=("$name")
-                echo "Successfully required module: $name"
-            else
-                echo "Failed to require module: $name"
-                failed_modules+=("$name")
-            fi
-        fi
-    done
-    set -e
-}
-
-# Define color codes
-GREEN="\033[0;32m"
-RED="\033[0;31m"
-NC="\033[0m" # No Color
-
-# Print summary of the require checks
-print_summary() {
-    echo -e "\n======================================================"
-    if [[ "$check_passed" == "true" ]]; then
-        echo -e "${GREEN}Require check succeeded for the following modules:${NC}"
-        for module in "${successful_modules[@]}"; do
-            echo -e "  ${GREEN}- $module${NC}"
-        done
-        echo "All lua modules were checked."
-    else
-        echo -e "${RED}No successful require checks.${NC}"
-    fi
-
-    # Print any modules that failed with improved formatting and color
-    if [ "${#failed_modules[@]}" -gt 0 ]; then
-        echo -e "\n${RED}Require check failed for the following modules:${NC}"
-        for module in "${failed_modules[@]}"; do
-            echo -e "  ${RED}- $module${NC}"
-        done
-        echo -e "\n${RED}Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check${NC}"
-    fi
-    echo "======================================================"
-
-    if [ "${#failed_modules[@]}" -gt 0 ]; then
-        return 1
-    fi
-}
-
-# Main entry point: orchestrates discovery, require checks, and summary
-neovimRequireCheckHook() {
-    echo "Executing neovimRequireCheckHook"
-
-    if [ "${nvimRequireCheck[*]}" = "" ]; then
-        echo "nvimRequireCheck is empty; entering discovery mode"
-        # Auto-discovery mode
-        if ! discover_modules; then
-            echo "No modules found during discovery; exiting hook"
-            return
-        fi
-    else
-        echo "nvimRequireCheck is pre-populated; entering manual check mode"
-    fi
-
-    run_require_checks
-    print_summary
-}
-
-echo "Using neovimRequireCheckHook"
-appendToVar preDistPhases neovimRequireCheckHook
diff --git a/pkgs/applications/editors/vim/plugins/vim-command-check-hook.sh b/pkgs/applications/editors/vim/plugins/vim-command-check-hook.sh
deleted file mode 100644
index 402910fd0cbd..000000000000
--- a/pkgs/applications/editors/vim/plugins/vim-command-check-hook.sh
+++ /dev/null
@@ -1,25 +0,0 @@
-# Setup hook for checking whether a vim command exists
-echo "Sourcing vim-command-check-hook.sh"
-
-vimCommandCheckHook () {
-    echo "Executing vimCommandCheckHook"
-
-    if [ -n "$vimCommandCheck" ]; then
-        echo "Check whether the following modules can be imported: $vimCommandCheck"
-
-		# editorconfig-checker-disable
-        export HOME="$TMPDIR"
-        @vimBinary@ -es -n -u NONE -i NONE --clean -V1 --cmd "set rtp+=$out" \
-			--cmd "runtime! plugin/*.vim"  <<-EOF
-			if exists(":$vimCommandCheck") == 2
-				cquit 0
-			else
-				cquit 1
-			fi
-			EOF
-    fi
-}
-
-echo "Using vimCommandCheckHook"
-appendToVar preDistPhases vimCommandCheckHook
-
diff --git a/pkgs/applications/editors/vim/plugins/vim-gen-doc-hook.sh b/pkgs/applications/editors/vim/plugins/vim-gen-doc-hook.sh
deleted file mode 100644
index a14d3f0dd08b..000000000000
--- a/pkgs/applications/editors/vim/plugins/vim-gen-doc-hook.sh
+++ /dev/null
@@ -1,30 +0,0 @@
-echo "Sourcing vim-gen-doc-hook"
-
-# the doc folder is copied via the copy_directories entry of the rockspec
-# in the folder gitsigns.nvim-scm-1-rocks/gitsigns.nvim/scm-1
-vimPluginGenTags() {
-    echo "Executing vimPluginGenTags"
-
-    target="$out/@rtpPath@"
-    mkdir -p $out/@rtpPath@
-
-    # build help tags
-    if [ -d "$target/doc" ]; then
-        echo "Building help tags"
-        if ! @vimBinary@ -N -u NONE -i NONE -n -E -s -V1 -c "helptags $target/doc" +quit!; then
-        echo "Failed to build help tags!"
-        exit 1
-        fi
-    else
-        echo "No docs available for $target"
-    fi
-
-    if [ -n "$addonInfo" ]; then
-        echo "$addonInfo" > $target/addon-info.json
-    fi
-
-    echo "Finished executing vimPluginGenTags"
-}
-
-preFixupHooks+=(vimPluginGenTags)
-
diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
index 288fc44ba55f..820ca3d1ff91 100644
--- a/pkgs/applications/editors/vim/plugins/vim-utils.nix
+++ b/pkgs/applications/editors/vim/plugins/vim-utils.nix
@@ -423,7 +423,7 @@ rec {
         vimBinary = "${vim}/bin/vim";
         inherit rtpPath;
       };
-    } ./vim-gen-doc-hook.sh
+    } ./hooks/vim-gen-doc-hook.sh
   ) { };
 
   vimCommandCheckHook = callPackage (
@@ -435,7 +435,7 @@ rec {
         vimBinary = "${neovim-unwrapped}/bin/nvim";
         inherit rtpPath;
       };
-    } ./vim-command-check-hook.sh
+    } ./hooks/vim-command-check-hook.sh
   ) { };
 
   neovimRequireCheckHook = callPackage (
@@ -447,7 +447,7 @@ rec {
         nvimBinary = "${neovim-unwrapped}/bin/nvim";
         inherit rtpPath;
       };
-    } ./neovim-require-check-hook.sh
+    } ./hooks/neovim-require-check-hook.sh
   ) { };
 
   inherit
