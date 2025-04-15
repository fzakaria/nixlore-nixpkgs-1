From: "Joshua Skrzypek" <jskrzypek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] void-editor: init at 1.99.30001
Date: Tue, 15 Apr 2025 21:47:44 +0000
Message-ID: <398996.patch.781687563b1d@nixpkgs.nixlore.dev>
In-Reply-To: <398996@nixpkgs.nixlore.dev>
References: <398996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398996/commits/781687563b1d7820768d1cba0fdb19209ffd1ec2
X-GitHub-Login: jskrzypek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/void-editor/package.nix       | 94 +++++++++++++++++++
 .../vo/void-editor/update-void-editor.sh      | 42 +++++++++
 pkgs/top-level/all-packages.nix               |  6 ++
 3 files changed, 142 insertions(+)
 create mode 100644 pkgs/by-name/vo/void-editor/package.nix
 create mode 100755 pkgs/by-name/vo/void-editor/update-void-editor.sh

diff --git a/pkgs/by-name/vo/void-editor/package.nix b/pkgs/by-name/vo/void-editor/package.nix
new file mode 100644
index 000000000000..1af8b2d222e7
--- /dev/null
+++ b/pkgs/by-name/vo/void-editor/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  vscode-generic,
+  fetchurl,
+  nixosTests,
+  commandLineArgs ? "",
+  useVSCodeRipgrep ? stdenv.isDarwin,
+}:
+
+let
+  pname = "void-editor";
+  version = "1.99.30001";
+
+  inherit (stdenv.hostPlatform) system;
+
+  throwSystem = throw "Unsupported system: ${system}";
+
+  archive_fmt = if stdenv.isDarwin then "zip" else "tar.gz";
+
+  mkFetchurl =
+    { plat, hash }:
+    fetchurl {
+      url = "https://github.com/voideditor/binaries/releases/download/${version}/Void-${plat}-${version}.${archive_fmt}";
+      inherit hash;
+    };
+
+  sources = {
+    x86_64-linux = mkFetchurl {
+      plat = "linux-x64";
+      hash = "sha256-coq6oY/FAKMhLpaT0YN/8OLBYRt00sUKEobkAjCSsWs=";
+    };
+    aarch64-linux = mkFetchurl {
+      plat = "darwin-x64";
+      hash = "sha256-MXo9Zg6XebszqDQT5U3xEisj/MpRKgQfoPAAqDz4mU8=";
+    };
+    x86_64-darwin = mkFetchurl {
+      plat = "linux-arm64";
+      hash = "sha256-gfujUR2NYhwyj5FE+AsrMVPqW5gE5P85uvdR67r4P8E=";
+    };
+    aarch64-darwin = mkFetchurl {
+      plat = "darwin-arm64";
+      hash = "sha256-Gfe/IcKbL8OT2NEAOzA5NC1S54Qgl9/6hGSCUUsqhPY=";
+    };
+    armv7l-linux = mkFetchurl {
+      plat = "linux-armhf";
+      hash = "sha256-WQjWvCaaqBnMbA0vFijLOMYwRNAay4EucUAkp/iwCws=";
+    };
+  };
+
+  sourceRoot = lib.optionalString (!stdenv.isDarwin) ".";
+in
+(callPackage vscode-generic rec {
+  inherit
+    sourceRoot
+    commandLineArgs
+    useVSCodeRipgrep
+    pname
+    version
+    ;
+
+  # Please backport all compatible updates to the stable release.
+  # This is important for the extension ecosystem.
+  executableName = "void";
+  longName = "Void Editor";
+  shortName = "void";
+
+  src = sources.${system} or throwSystem;
+
+  tests = nixosTests.vscodium;
+
+  updateScript = ./update-void-editor.sh;
+
+  meta = with lib; {
+    description = ''
+      Void is the open-source Cursor alternative.
+    '';
+    longDescription = ''
+      Open source source code editor fork of VSCode adding integrated
+      agentic code assitant features, akin to Cursor (i.e., code-cursor).
+    '';
+    homepage = "https://voideditor.com";
+    downloadPage = "https://github.com/voideditor/binaries/releases";
+    license = licenses.apsl20;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ jskrzypek ];
+    mainProgram = "void";
+    platforms = builtins.attrNames sources;
+  };
+})
+// {
+  inherit sources;
+}
diff --git a/pkgs/by-name/vo/void-editor/update-void-editor.sh b/pkgs/by-name/vo/void-editor/update-void-editor.sh
new file mode 100755
index 000000000000..f23a5b3765c0
--- /dev/null
+++ b/pkgs/by-name/vo/void-editor/update-void-editor.sh
@@ -0,0 +1,42 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl yq coreutils common-updater-scripts
+set -eu -o pipefail
+
+currentVersion=$(nix-instantiate --eval -E "with import ./. {}; void-editor.version or (lib.getVersion void-editor)" | tr -d '"')
+# VOID_EDITOR_VERSION=${VOID_EDITOR_VERSION:-}
+declare -A platforms=( [x86_64-linux]='linux-x64' [aarch64-linux]='linux-arm64' [x86_64-darwin]='darwin-x64' [aarch64-darwin]='darwin-arm64' [armv7l-linux]='linux-armhf' )
+declare -A archive_fmts=( [x86_64-linux]='tar.gz' [aarch64-linux]='tar.gz' [x86_64-darwin]='zip' [aarch64-darwin]='zip' [armv7l-linux]='tar.gz' )
+declare -A updates=( )
+first_version=""
+
+for platform in "${!platforms[@]}"; do
+    arch="${platforms[$platform]}"
+    archive_fmt="${archive_fmts[$platform]}"
+    version=$(curl -Ls -w %{url_effective} -o /dev/null https://github.com/voideditor/binaries/releases/latest | awk -F'/' '{print $NF}')
+
+    if [[ "$version" == "$currentVersion" ]]; then
+      >&2 echo "Latest version is current: $version $currentVersion"
+      exit 0
+    fi
+    if [[ -z "$first_version" ]]; then
+      first_version="$version"
+      first_platform="$platform"
+    elif [[ "$version" != "$first_version" ]]; then
+      >&2 echo "Multiple versions found: $first_version ($first_platform) and $version ($platform)"
+      exit 1
+    fi
+    url="https://github.com/voideditor/binaries/releases/download/${version}/Void-${arch}-${version}.${archive_fmt}"
+    # Exits with code 22 if not downloadable
+    curl --output /dev/null --silent --head --fail "$url" && >&2 echo "Downloaded $version for $platform"
+    updates+=( [$platform]="$(jq --arg version "$version" --arg url "$url" -nc '$ARGS.named | {version, url}')" )
+done
+
+# Install updates
+for platform in "${!updates[@]}"; do
+  result=${updates[$platform]}
+  version=$(jq -r '.version' <<<"$result")
+  url=$(jq -r '.url' <<<"$result")
+  source=$(nix-prefetch-url "$url" --name "void-editor-$version")
+  hash=$(nix-hash --to-sri --type sha256 "$source")
+  update-source-version void-editor "$version" "$hash" --system="$platform" --ignore-same-version --source-key="sources.$platform"
+done
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8ee758e94c6..7adfc9a271ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16370,6 +16370,12 @@ with pkgs;
   vscodium-fhs = vscodium.fhs;
   vscodium-fhsWithPackages = vscodium.fhsWithPackages;
 
+  void-editor = callPackage ../by-name/vo/void-editor/package.nix {
+    vscode-generic = ../applications/editors/vscode/generic.nix;
+  };
+  void-editor-fhs = void-editor.fhs;
+  void-editor-fhsWithPackages = void-editor.fhsWithPackages;
+
   windsurf = callPackage ../by-name/wi/windsurf/package.nix {
     vscode-generic = ../applications/editors/vscode/generic.nix;
   };
