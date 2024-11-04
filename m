From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] license-compliance-hook: init
Date: Mon, 04 Nov 2024 19:44:16 +0000
Message-ID: <353697.patch.9060efd98236@nixpkgs.nixlore.dev>
In-Reply-To: <353697@nixpkgs.nixlore.dev>
References: <353697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353697/commits/9060efd98236fc568532101ef2be56292c3f028a
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../common-licenses.nix                       | 42 +++++++++++
 .../li/license-compliance-hook/package.nix    | 31 ++++++++
 .../li/license-compliance-hook/setup-hook.sh  | 71 +++++++++++++++++++
 3 files changed, 144 insertions(+)
 create mode 100644 pkgs/by-name/li/license-compliance-hook/common-licenses.nix
 create mode 100644 pkgs/by-name/li/license-compliance-hook/package.nix
 create mode 100644 pkgs/by-name/li/license-compliance-hook/setup-hook.sh

diff --git a/pkgs/by-name/li/license-compliance-hook/common-licenses.nix b/pkgs/by-name/li/license-compliance-hook/common-licenses.nix
new file mode 100644
index 000000000000..8666d96c5b71
--- /dev/null
+++ b/pkgs/by-name/li/license-compliance-hook/common-licenses.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  name = "common-licenses";
+  version = "3.25.0";
+
+  src = fetchFromGitHub {
+    owner = "spdx";
+    repo = "license-list-data";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-0UmeSwIWEYWyGkoVqh6cKv6lx+7fjBpDanr6yo3DN0s=";
+  };
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/common-licenses
+    for file in text/*; do
+      mv $file $out/share/common-licenses/$(basename $file | sed 's/\(.*\)\..*/\1/')
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "SPDX common plaintext license files";
+    homepage = "https://spdx.org/licenses/";
+    license = lib.licenses.publicDomain; # Computer-generated files have no license
+    maintainers = with lib.maintainers; [ pandapip1 ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/li/license-compliance-hook/package.nix b/pkgs/by-name/li/license-compliance-hook/package.nix
new file mode 100644
index 000000000000..e7819c1a1054
--- /dev/null
+++ b/pkgs/by-name/li/license-compliance-hook/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  makeSetupHook,
+  callPackage,
+  replaceVars,
+  jq,
+}:
+
+let
+  common-licenses = callPackage ./common-licenses.nix { };
+in
+makeSetupHook
+  {
+    name = "license-compliance-hook";
+
+    passthru = {
+      inherit common-licenses;
+    };
+
+    meta = {
+      description = "Setup hook for enforcing license compliance";
+      maintainers = with lib.maintainers; [ pandapip1 ];
+      platforms = lib.platforms.all;
+    };
+  }
+  (
+    replaceVars ./setup-hook.sh {
+      jq = lib.getExe jq;
+      common-licenses = "${common-licenses}/share/common-licenses";
+    }
+  )
diff --git a/pkgs/by-name/li/license-compliance-hook/setup-hook.sh b/pkgs/by-name/li/license-compliance-hook/setup-hook.sh
new file mode 100644
index 000000000000..1db0ea2b662f
--- /dev/null
+++ b/pkgs/by-name/li/license-compliance-hook/setup-hook.sh
@@ -0,0 +1,71 @@
+postInstallHooks+=('licenseComplianceHook')
+
+licenseComplianceHook () {
+  # Ensure NIX_ATTRS_JSON_FILE exists
+  if [ -z $NIX_ATTRS_JSON_FILE ]; then
+    echo "license-compliance-hook: NIX_ATTRS_JSON_FILE not set, is __structuredAttrs set to true?" >&2
+    exit 1
+  fi
+  if [ ! -f $NIX_ATTRS_JSON_FILE ]; then
+    echo "license-compliance-hook: NIX_ATTRS_JSON_FILE not found" >&2
+    exit 1
+  fi
+
+  # Ensure that includeLicenses is set to an attribute set or list in NIX_ATTRS_JSON_FILE
+  includeLicenses=$(@jq@ -r '.includeLicenses' $NIX_ATTRS_JSON_FILE)
+  if [ "$includeLicenses" = "null" ]; then
+    echo "license-compliance-hook: includeLicenses not set in derivation" >&2
+    exit 1
+  fi
+  if [ $(@jq@ -r 'type' <<< $includeLicenses) != "object" ]; then
+    echo "license-compliance-hook: includeLicenses wrong type in derivation (expected AttrSet)" >&2
+    exit 1
+  fi
+
+  # Make license directory
+  mkdir -p $out/share/doc/licenses
+
+  ls -la .
+
+  # Iterate over includeLicenses keys
+  for license in $(@jq@ -r '.includeLicenses | keys[]' $NIX_ATTRS_JSON_FILE); do
+    licenseData=$(@jq@ ".includeLicenses[\"$license\"]" $NIX_ATTRS_JSON_FILE)
+    # If we're a string, look for a file
+    if @jq@ -r 'type' <<< $licenseData | grep -q string; then
+      echo "DEBUG 2: $license"
+      licenseFile=$(@jq@ -r ".includeLicenses[\"$license\"]" $NIX_ATTRS_JSON_FILE)
+      # Check that the file exists
+      if [ ! -f $licenseFile ]; then
+        echo "license-compliance-hook: $licenseFile not found" >&2
+        exit 1
+      fi
+      # Check that the license is not already in the licenses directory
+      if [ -f $out/share/doc/licenses/$license ]; then
+        echo "license-compliance-hook: $license already exists in licenses directory" >&2
+        exit 1
+      fi
+      # Copy the license
+      cp $licenseFile $out/share/doc/licenses/$license
+    fi
+    # If we're an object, look for spdxId
+    if @jq@ -r 'type' <<< $licenseData | grep -q object; then
+      spdxId=$(@jq@ -r '.spdxId' <<< $licenseData)
+      if [ $spdxId == "null" ]; then
+        echo "license-compliance-hook: spdxId not set for $license" >&2
+        exit 1
+      fi
+      # Check that the license is in common-licenses
+      if [ ! -f @common-licenses@/$spdxId ]; then
+        echo "license-compliance-hook: $spdxId not found in common-licenses" >&2
+        exit 1
+      fi
+      # Check that the license is not already in the licenses directory
+      if [ -f $out/share/doc/licenses/$license ]; then
+        echo "license-compliance-hook: $license already exists in licenses directory" >&2
+        exit 1
+      fi
+      # Symlink the license
+      ln -s @common-licenses@/$spdxId $out/share/doc/licenses/$license
+    fi
+  done
+}
