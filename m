From: "Casey Link" <14830+Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocis-bin: init 7.0.1 through 8.1.0
Date: Tue, 20 May 2025 17:54:52 +0000
Message-ID: <409138.patch.532fc7c779c1@nixpkgs.nixlore.dev>
In-Reply-To: <409138@nixpkgs.nixlore.dev>
References: <409138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409138/commits/532fc7c779c1938223d74c2258f7edae2db1346e
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/owncloud/ocis/releases/tag/v7.0.1
https://github.com/owncloud/ocis/releases/tag/v7.1.4
https://github.com/owncloud/ocis/releases/tag/v7.2.0
https://github.com/owncloud/ocis/releases/tag/v7.3.2
https://github.com/owncloud/ocis/releases/tag/v8.0.6
https://github.com/owncloud/ocis/releases/tag/v8.1.0
---
 doc/release-notes/rl-2611.section.md   |   4 +
 pkgs/by-name/oc/ocis_5-bin/package.nix |  80 --------
 pkgs/by-name/oc/ocis_5-bin/update.py   | 270 -------------------------
 pkgs/servers/ocis-bin/default.nix      | 118 +++++++++++
 pkgs/servers/ocis-bin/generic.nix      |  75 +++++++
 pkgs/servers/ocis-bin/update-bin.py    | 142 +++++++++++++
 pkgs/top-level/all-packages.nix        |  10 +
 7 files changed, 349 insertions(+), 350 deletions(-)
 delete mode 100644 pkgs/by-name/oc/ocis_5-bin/package.nix
 delete mode 100755 pkgs/by-name/oc/ocis_5-bin/update.py
 create mode 100644 pkgs/servers/ocis-bin/default.nix
 create mode 100644 pkgs/servers/ocis-bin/generic.nix
 create mode 100755 pkgs/servers/ocis-bin/update-bin.py

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 627d57573989..2125dfd88ace 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -18,6 +18,10 @@
 
 - `sing-box` now supports NaïveProxy outbounds.
 
+- Added `ocis_70-bin`, `ocis_71-bin`, `ocis_72-bin`, `ocis_73-bin`,
+  `ocis_80-bin`, and `ocis_81-bin` to provide every required production
+  release in the ownCloud Infinite Scale upgrade path from 5.0.x to 8.1.x.
+
 ## Backward Incompatibilities {#sec-nixpkgs-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/oc/ocis_5-bin/package.nix b/pkgs/by-name/oc/ocis_5-bin/package.nix
deleted file mode 100644
index 00e35dfab40c..000000000000
--- a/pkgs/by-name/oc/ocis_5-bin/package.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  fetchurl,
-  lib,
-  stdenv,
-  autoPatchelfHook,
-}:
-
-let
-  arch =
-    {
-      i686-linux = "386";
-      x86_64-linux = "amd64";
-      aarch64-linux = "arm64";
-      armv7l-linux = "arm";
-      aarch64-darwin = "arm64";
-    }
-    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  os =
-    if stdenv.hostPlatform.isLinux then
-      "linux"
-    else if stdenv.hostPlatform.isDarwin then
-      "darwin"
-    else
-      throw "Unsupported OS";
-
-  hash =
-    {
-      hash_386-linux = "sha256-2RtkxtVk7YN7CfsIBpMP85g84MNTzrnEgk10eFdfyyw=";
-      hash_amd64-linux = "sha256-tmUfDKLO35qCs1hauJQKhJhcnMhqOpcqDFtAggMFhLE=";
-      hash_arm64-linux = "sha256-ggRDW1cnTHMQKvOvCDH3eptH3O3PgYaondlzOGHTjio=";
-      hash_arm-linux = "sha256-uMLRow1NeHufSI5B4k5qSIfH3lTxg+WxzLxgdedAz40=";
-      hash_arm64-darwin = "sha256-k5X2ZInFS/HlToOZPX23TRJqlx/XM1ZG++Xr4BHn8SY=";
-    }
-    ."hash_${arch}-${os}";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ocis_5-bin";
-  version = "5.0.9";
-
-  src = fetchurl {
-    url = "https://github.com/owncloud/ocis/releases/download/v${finalAttrs.version}/ocis-${finalAttrs.version}-${os}-${arch}";
-    inherit hash;
-  };
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [ autoPatchelfHook ];
-
-  installPhase = ''
-    runHook preInstall
-    install -D $src $out/bin/ocis
-    runHook postInstall
-  '';
-
-  passthru.updateScript = ./update.py;
-
-  meta = {
-    description = "ownCloud Infinite Scale Stack";
-    homepage = "https://owncloud.dev/ocis/";
-    changelog = "https://github.com/owncloud/ocis/releases/tag/v${finalAttrs.version}";
-    # oCIS is licensed under non-free EULA which can be found here :
-    # https://github.com/owncloud/ocis/releases/download/v5.0.1/End-User-License-Agreement-for-ownCloud-Infinite-Scale.pdf
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      ramblurr
-      bhankas
-      ramblurr
-    ];
-
-    platforms =
-      (lib.intersectLists lib.platforms.linux (
-        lib.platforms.arm ++ lib.platforms.aarch64 ++ lib.platforms.x86
-      ))
-      ++ lib.platforms.darwin;
-
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    mainProgram = "ocis";
-  };
-})
diff --git a/pkgs/by-name/oc/ocis_5-bin/update.py b/pkgs/by-name/oc/ocis_5-bin/update.py
deleted file mode 100755
index 8436e735b6cb..000000000000
--- a/pkgs/by-name/oc/ocis_5-bin/update.py
+++ /dev/null
@@ -1,270 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i python3 -p common-updater-scripts gnused nix coreutils python312
-"""
-Updater script for the ocis_5-bin package.
-
-This script fetches an HTML table from a specified URL and parses it to determine the release type
-(either "Rolling" or "Production") of a given software version. It uses the built-in urllib.request
-for fetching the HTML content and the built-in html.parser for parsing the HTML. By relying only on
-standard library modules, we avoid dependencies on third-party libraries, which simplifies deployment
-and improves portability.
-"""
-import urllib.request
-import os
-import subprocess
-import json
-import sys
-from datetime import datetime
-from html.parser import HTMLParser
-
-TRACKING_CHANNEL = "Production"  # Either Rolling or Production
-
-GITHUB_TOKEN = os.getenv("GITHUB_TOKEN", None)
-
-MAJOR_VERSION = 5
-PKG_NAME = f"ocis_{MAJOR_VERSION}-5"
-
-class TableParser(HTMLParser):
-    def __init__(self, version):
-        super().__init__()
-        self.version = version
-        self.in_td = False
-        self.current_row = []
-        self.release_type = None
-        self.in_target_row = False
-
-    def handle_starttag(self, tag, attrs):
-        if tag == "td":
-            self.in_td = True
-
-        if tag == "a":
-            href = dict(attrs).get("href", "")
-            if self.version in href:
-                self.in_target_row = True
-
-    def handle_endtag(self, tag):
-        if tag == "td":
-            self.in_td = False
-
-        if tag == "tr" and self.in_target_row:
-            self.release_type = self.current_row[1]
-            self.in_target_row = False
-
-        if tag == "tr":
-            self.current_row = []
-
-    def handle_data(self, data):
-        if self.in_td:
-            self.current_row.append(data.strip())
-
-
-def get_release_type(content, version):
-    parser = TableParser(version)
-    parser.feed(content)
-    return parser.release_type
-
-
-def get_all_versions():
-    """Get versions from GitHub releases with pagination (up to 10 pages)."""
-    versions = []
-    page = 1
-    max_pages = 10
-    per_page = 30
-
-    while page <= max_pages:
-        url = f"https://api.github.com/repos/owncloud/ocis/releases?page={page}&per_page={per_page}"
-        req = urllib.request.Request(url)
-
-        if GITHUB_TOKEN:
-            req.add_header("Authorization", f"Bearer {GITHUB_TOKEN}")
-
-        req.add_header("Accept", "application/vnd.github.v3+json")
-        req.add_header("User-Agent", "ocis-bin-updater-script")
-
-        with urllib.request.urlopen(req) as response:
-            if response.status != 200:
-                raise Exception(f"HTTP request failed with status {response.status}")
-
-            data = response.read()
-            releases = json.loads(data)
-
-            if not releases:
-                break
-
-            for release in releases:
-                version = release["tag_name"].lstrip("v")
-                published_date = datetime.strptime(
-                    release["published_at"], "%Y-%m-%dT%H:%M:%SZ"
-                )
-                versions.append({"version": version, "published_date": published_date})
-
-            page += 1
-
-            if len(releases) < per_page:
-                break
-
-    if not versions:
-        raise Exception("No releases found in GitHub API response")
-
-    return versions
-
-
-def get_current_version():
-    result = subprocess.run(
-        [
-            "nix-instantiate",
-            "--eval",
-            "-E",
-            f"with import ./. {{}}; {PKG_NAME}.version or (lib.getVersion {PKG_NAME})",
-        ],
-        capture_output=True,
-        text=True,
-    )
-    result.check_returncode()
-    return result.stdout.strip().strip('"')
-
-
-def get_hash(os_name, arch, version):
-    url = f"https://github.com/owncloud/ocis/releases/download/v{version}/ocis-{version}-{os_name}-{arch}"
-    result = subprocess.run(
-        ["nix-prefetch-url", "--type", "sha256", url], capture_output=True, text=True
-    )
-    result.check_returncode()
-    pkg_hash = result.stdout.strip()
-    result = subprocess.run(
-        ["nix", "hash", "to-sri", f"sha256:{pkg_hash}"], capture_output=True, text=True
-    )
-    result.check_returncode()
-    return result.stdout.strip()
-
-
-def update_source_version(pkg_name, version, hash_value, system):
-    subprocess.run(
-        [
-            "update-source-version",
-            pkg_name,
-            version,
-            hash_value,
-            f"--system={system}",
-            "--ignore-same-version",
-        ],
-        check=True,
-    )
-
-
-def main():
-    print("Fetching all versions from GitHub API (with pagination)...")
-    all_versions = get_all_versions()
-    print(f"Found {len(all_versions)} versions across multiple pages")
-
-    if not all_versions:
-        print("Error: No versions fetched from GitHub API")
-        sys.exit(1)
-
-    # We depend on the fact that versions are sorted reverse chronologically
-    for version in all_versions:
-        if version["version"].startswith(str(MAJOR_VERSION)):
-            latest_version = version
-            break
-    print(f"Latest version from GitHub: {latest_version['version']}")
-
-    nix_current_version = get_current_version()
-    print(f"Current nix version: {nix_current_version}")
-
-    current_version = None
-    for version in all_versions:
-        if nix_current_version == version["version"]:
-            current_version = version
-            break
-
-    if not current_version:
-        available_versions = [v["version"] for v in all_versions]
-        print(
-            f"Error: Cannot find GitHub release for current nix version {nix_current_version}"
-        )
-        print(
-            f"Available versions (searched {len(available_versions)} across multiple pages): {', '.join(available_versions[:10])}..."
-        )
-        sys.exit(1)
-
-    print(f"Found current version {current_version['version']} in GitHub releases")
-
-    if current_version == latest_version:
-        print(f"{PKG_NAME} is already up-to-date: {current_version['version']}")
-        return
-
-    print("Fetching release roadmap information...")
-    roadmap_url = "https://owncloud.dev/ocis/release_roadmap/"
-    try:
-        response = urllib.request.urlopen(roadmap_url)
-        content = response.read().decode("utf-8")
-
-        latest_version_channel = get_release_type(content, latest_version["version"])
-        current_version_channel = get_release_type(content, current_version["version"])
-
-        print(
-            f"Latest version {latest_version['version']} is in channel: {latest_version_channel}"
-        )
-        print(
-            f"Current version {current_version['version']} is in channel: {current_version_channel}"
-        )
-    except Exception as e:
-        print(f"Warning: Failed to fetch release roadmap information: {e}")
-        print("Proceeding with update using latest version")
-        latest_version_channel = TRACKING_CHANNEL
-        current_version_channel = TRACKING_CHANNEL
-
-    target_version = None
-    if latest_version_channel == TRACKING_CHANNEL:
-        target_version = latest_version
-        print(
-            f"Using latest version {latest_version['version']} as it is in the {TRACKING_CHANNEL} channel"
-        )
-    elif latest_version_channel != TRACKING_CHANNEL:
-        print(f"Looking for a newer version in the {TRACKING_CHANNEL} channel...")
-        for version in all_versions:
-            try:
-                channel = get_release_type(content, version["version"])
-                if (
-                    channel == TRACKING_CHANNEL
-                    and version["published_date"] > current_version["published_date"]
-                ):
-                    target_version = version
-                    print(
-                        f"{PKG_NAME} found newer version {version['version']} in channel {TRACKING_CHANNEL}"
-                    )
-                    break
-            except Exception as e:
-                print(
-                    f"Warning: Failed to determine channel for version {version['version']}: {e}"
-                )
-
-    if not target_version:
-        print(
-            f"{PKG_NAME} could not find newer version in {TRACKING_CHANNEL} than the current {current_version['version']}"
-        )
-        return
-
-    print(
-        f"Updating {PKG_NAME} from {current_version['version']} to {target_version['version']}"
-    )
-
-    systems = [
-        ("darwin", "arm64", "aarch64-darwin"),
-        ("linux", "arm64", "aarch64-linux"),
-        ("linux", "arm", "armv7l-linux"),
-        ("linux", "amd64", "x86_64-linux"),
-        ("linux", "386", "i686-linux"),
-    ]
-
-    for os_name, arch, system in systems:
-        print(f"Calculating hash for {os_name}-{arch}...")
-        hash_value = get_hash(os_name, arch, target_version["version"])
-        print(f"Updating package for {system}...")
-        update_source_version(PKG_NAME, target_version["version"], hash_value, system)
-
-    print(f"Successfully updated {PKG_NAME} to version {target_version['version']}")
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/servers/ocis-bin/default.nix b/pkgs/servers/ocis-bin/default.nix
new file mode 100644
index 000000000000..6e273f08cced
--- /dev/null
+++ b/pkgs/servers/ocis-bin/default.nix
@@ -0,0 +1,118 @@
+{ callPackage }:
+
+let
+  mkOcis = args: callPackage ./generic.nix args;
+in
+{
+  ocis_5-bin = mkOcis {
+    pname = "ocis_5-bin";
+    version = "5.0.9";
+    hashes = {
+      hash_386-linux = "sha256-2RtkxtVk7YN7CfsIBpMP85g84MNTzrnEgk10eFdfyyw=";
+      hash_amd64-linux = "sha256-tmUfDKLO35qCs1hauJQKhJhcnMhqOpcqDFtAggMFhLE=";
+      hash_arm64-linux = "sha256-ggRDW1cnTHMQKvOvCDH3eptH3O3PgYaondlzOGHTjio=";
+      hash_arm-linux = "sha256-uMLRow1NeHufSI5B4k5qSIfH3lTxg+WxzLxgdedAz40=";
+      hash_arm64-darwin = "sha256-k5X2ZInFS/HlToOZPX23TRJqlx/XM1ZG++Xr4BHn8SY=";
+    };
+    updateScript = [
+      ./update-bin.py
+      "ocis_5-bin"
+    ];
+  };
+
+  ocis_70-bin = mkOcis {
+    pname = "ocis_70-bin";
+    version = "7.0.1";
+    hashes = {
+      hash_386-linux = "sha256-eR5yPDwjbjCsm6/ynI/xCCyzlQUMXSlc7xPebNWQxZ8=";
+      hash_amd64-linux = "sha256-MOLyuhslnKJlCbCgm+bAg/K1pFk8Q8miREOuap3egBQ=";
+      hash_arm64-linux = "sha256-P1oZI7oGyQ8JmeXdBbG5WHqdXbR9zwPvHmmkiV0ajH8=";
+      hash_arm-linux = "sha256-RhXkCzT8fb5/au+nJLsHRYSgLpXwFzhx2vayR/P4cfg=";
+      hash_arm64-darwin = "sha256-s+Lv2OBrlRCTu4K89rJeirudzXrGBdjqKA2WBTwioUE=";
+    };
+    updateScript = [
+      ./update-bin.py
+      "ocis_70-bin"
+    ];
+  };
+
+  ocis_71-bin = mkOcis {
+    pname = "ocis_71-bin";
+    version = "7.1.4";
+    hashes = {
+      hash_386-linux = "sha256-fO/bdIj6Ez98ICjDN2r98ADsc+QxOKwcry5XfArNA54=";
+      hash_amd64-linux = "sha256-l+x+pd95nDznGu7i7PQr6v56bA4ajO2Q+SE/8XYBMPc=";
+      hash_arm64-linux = "sha256-jSbFMSAGwGcjuGPrbzHyh84Ww8LHStXw2oL3Y66j1H4=";
+      hash_arm-linux = "sha256-gyhquYsyuEIASjF51so6tE7iauP/Gk21jpZ2+iHICAQ=";
+      hash_arm64-darwin = "sha256-ryQvmTDq5M/MOXNj+ePS1lMwiTSpT/Z1oGhkuYst6dE=";
+    };
+    updateScript = [
+      ./update-bin.py
+      "ocis_71-bin"
+    ];
+  };
+
+  ocis_72-bin = mkOcis {
+    pname = "ocis_72-bin";
+    version = "7.2.0";
+    hashes = {
+      hash_386-linux = "sha256-YXEW4BOSoMdyZieXmCoH9oIR/9zBDmrkxthrX4ewfJc=";
+      hash_amd64-linux = "sha256-SPnT8OrEcYl/MlUhl7hnDl1SZHF+WV/+D33bfnFbSoY=";
+      hash_arm64-linux = "sha256-I8odwJEjqi4Jr8vyNDifjOwg6CznC898BpWYflgQj+M=";
+      hash_arm-linux = "sha256-qoyA0lSN8BBU0X5MajJquIWvnHmMY0fZy3T/RyHQyTA=";
+      hash_arm64-darwin = "sha256-KPvgvLjDtDSRHv233VUuK3oMh+8pJJovVWAoMzRqZZc=";
+    };
+    updateScript = [
+      ./update-bin.py
+      "ocis_72-bin"
+    ];
+  };
+
+  ocis_73-bin = mkOcis {
+    pname = "ocis_73-bin";
+    version = "7.3.2";
+    hashes = {
+      hash_386-linux = "sha256-2kjQyn0SgEYlD1VtoGXmWFNgja7gHnRWbcXmXbkDRn0=";
+      hash_amd64-linux = "sha256-gS5EGYJoPZQjkHf48h4+nc5xQV09kERr161ZbEnCI7k=";
+      hash_arm64-linux = "sha256-+ilnW14TG/33UwWZTNAtVrczHmMJRwoMXf7DuOi1sII=";
+      hash_arm-linux = "sha256-QBDn3jO0P0TmqHIEu2aRXM0Q5g1EHg+2meWsrMpj0nM=";
+      hash_arm64-darwin = "sha256-LSdazT9hn9cLJ9b0w3/Yk848Z0uqtSv+Pq5FQL8fhsg=";
+    };
+    updateScript = [
+      ./update-bin.py
+      "ocis_73-bin"
+    ];
+  };
+
+  ocis_80-bin = mkOcis {
+    pname = "ocis_80-bin";
+    version = "8.0.6";
+    hashes = {
+      hash_386-linux = "sha256-UgP16ltUQRYRfeR7TuHR8YDdajc7eMPmjkc53hTuKUc=";
+      hash_amd64-linux = "sha256-DU+cs+uh1aYpx7QVFS60BIvOlv5cWE9phOjsbSoB1zo=";
+      hash_arm64-linux = "sha256-PaTHzONx9ZFQJIt8G+Lqy1nSUmUpYsJSaXXqcsspu10=";
+      hash_arm-linux = "sha256-i81Wg+YUnpThbrMAp7CgVXFadcekdVT13Q/CinRdfzY=";
+      hash_arm64-darwin = "sha256-mIxrkAjSn9K/DIMqLw9pJFjd7VKRm8qQW5mmEJd8R/w=";
+    };
+    updateScript = [
+      ./update-bin.py
+      "ocis_80-bin"
+    ];
+  };
+
+  ocis_81-bin = mkOcis {
+    pname = "ocis_81-bin";
+    version = "8.1.0";
+    hashes = {
+      hash_386-linux = "sha256-sPv7H3zMNj2rcP7hOnkakssdPshyVu91mxjhbja1oQ0=";
+      hash_amd64-linux = "sha256-jhGTMZkegKZYQAiEwX5LX9irUuBzrhMzhlAKXVUD6yU=";
+      hash_arm64-linux = "sha256-7wlOBm/xKCphRXFbVhlsQpNl03/oPHqZ6qkbz6VCA6U=";
+      hash_arm-linux = "sha256-dhvr7mjgMbMqVpAhqAxUhNtGBYv+7JfJIA3F6r1URUs=";
+      hash_arm64-darwin = "sha256-Nj+OjLwtn1cWwC/pAXMp/IpzvFiT6ASAZr7NMb39S8U=";
+    };
+    updateScript = [
+      ./update-bin.py
+      "ocis_81-bin"
+    ];
+  };
+}
diff --git a/pkgs/servers/ocis-bin/generic.nix b/pkgs/servers/ocis-bin/generic.nix
new file mode 100644
index 000000000000..c2610e56057d
--- /dev/null
+++ b/pkgs/servers/ocis-bin/generic.nix
@@ -0,0 +1,75 @@
+{
+  autoPatchelfHook,
+  fetchurl,
+  hashes,
+  lib,
+  maintainers ? [ lib.maintainers.ramblurr ],
+  nixosTests,
+  pname,
+  stdenv,
+  updateScript,
+  version,
+}:
+
+let
+  systemToArch = {
+    i686-linux = "386";
+    x86_64-linux = "amd64";
+    aarch64-linux = "arm64";
+    armv7l-linux = "arm";
+    aarch64-darwin = "arm64";
+  };
+
+  arch =
+    systemToArch.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  os =
+    if stdenv.hostPlatform.isLinux then
+      "linux"
+    else if stdenv.hostPlatform.isDarwin then
+      "darwin"
+    else
+      throw "Unsupported OS";
+
+  hash = hashes."hash_${arch}-${os}";
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/owncloud/ocis/releases/download/v${finalAttrs.version}/ocis-${finalAttrs.version}-${os}-${arch}";
+    inherit hash;
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D $src $out/bin/ocis
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests.ocis = nixosTests.ocis.${finalAttrs.pname};
+    inherit updateScript;
+  };
+
+  meta = {
+    description = "ownCloud Infinite Scale Stack";
+    homepage = "https://owncloud.dev/ocis/";
+    changelog = "https://github.com/owncloud/ocis/releases/tag/v${finalAttrs.version}";
+    # oCIS is licensed under a non-free EULA:
+    # https://github.com/owncloud/ocis/releases/download/v5.0.1/End-User-License-Agreement-for-ownCloud-Infinite-Scale.pdf
+    license = lib.licenses.unfree;
+    inherit maintainers;
+    platforms = builtins.attrNames systemToArch;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "ocis";
+  };
+})
diff --git a/pkgs/servers/ocis-bin/update-bin.py b/pkgs/servers/ocis-bin/update-bin.py
new file mode 100755
index 000000000000..837dcb396eb6
--- /dev/null
+++ b/pkgs/servers/ocis-bin/update-bin.py
@@ -0,0 +1,142 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i python3 -p common-updater-scripts nix python3
+
+import json
+import os
+import re
+import subprocess
+import sys
+import urllib.request
+
+GITHUB_TOKEN = os.getenv("GITHUB_TOKEN")
+if len(sys.argv) != 2:
+    raise SystemExit(f"usage: {sys.argv[0]} PACKAGE_NAME")
+PACKAGE_NAME = sys.argv[1]
+SYSTEMS = [
+    ("darwin", "arm64", "aarch64-darwin"),
+    ("linux", "arm64", "aarch64-linux"),
+    ("linux", "arm", "armv7l-linux"),
+    ("linux", "amd64", "x86_64-linux"),
+    ("linux", "386", "i686-linux"),
+]
+
+
+def github_request(url):
+    request = urllib.request.Request(url)
+    request.add_header("Accept", "application/vnd.github+json")
+    request.add_header("User-Agent", "nixpkgs-ocis-bin-updater")
+    if GITHUB_TOKEN:
+        request.add_header("Authorization", f"Bearer {GITHUB_TOKEN}")
+    return request
+
+
+def current_version():
+    result = subprocess.run(
+        [
+            "nix-instantiate",
+            "--eval",
+            "--raw",
+            "-A",
+            f"{PACKAGE_NAME}.version",
+        ],
+        check=True,
+        capture_output=True,
+        text=True,
+    )
+    return result.stdout.strip()
+
+
+def releases():
+    result = []
+    page = 1
+    while True:
+        url = (
+            "https://api.github.com/repos/owncloud/ocis/releases"
+            f"?per_page=100&page={page}"
+        )
+        with urllib.request.urlopen(github_request(url)) as response:
+            batch = json.load(response)
+        if not batch:
+            return result
+        result.extend(batch)
+        page += 1
+
+
+def latest_patch(version):
+    major_minor = ".".join(version.split(".")[:2])
+    pattern = re.compile(rf"^{re.escape(major_minor)}\.[0-9]+$")
+    candidates = []
+    for release in releases():
+        release_version = release["tag_name"].removeprefix("v")
+        if (
+            not release["draft"]
+            and not release["prerelease"]
+            and pattern.fullmatch(release_version)
+        ):
+            candidates.append(release_version)
+    if not candidates:
+        raise RuntimeError(f"No stable {major_minor}.x releases found")
+    return max(candidates, key=lambda value: tuple(map(int, value.split("."))))
+
+
+def source_hash(version, os_name, arch):
+    filename = f"ocis-{version}-{os_name}-{arch}"
+    url = (
+        f"https://github.com/owncloud/ocis/releases/download/v{version}/"
+        f"{filename}.sha256"
+    )
+    with urllib.request.urlopen(github_request(url)) as response:
+        checksum = response.read().decode().split()[0]
+    if not re.fullmatch(r"[0-9a-f]{64}", checksum):
+        raise RuntimeError(f"Invalid checksum for {filename}: {checksum}")
+    result = subprocess.run(
+        [
+            "nix",
+            "hash",
+            "convert",
+            "--hash-algo",
+            "sha256",
+            "--to",
+            "sri",
+            checksum,
+        ],
+        check=True,
+        capture_output=True,
+        text=True,
+    )
+    return result.stdout.strip()
+
+
+def update(version, hash_value, system):
+    subprocess.run(
+        [
+            "update-source-version",
+            PACKAGE_NAME,
+            version,
+            hash_value,
+            f"--system={system}",
+            "--ignore-same-version",
+            "--file=pkgs/servers/ocis-bin/default.nix",
+        ],
+        check=True,
+    )
+
+
+def main():
+    old_version = current_version()
+    new_version = latest_patch(old_version)
+    if new_version == old_version:
+        print(f"{PACKAGE_NAME} is already up-to-date at {old_version}")
+        return
+
+    print(f"Updating {PACKAGE_NAME} from {old_version} to {new_version}")
+    for os_name, arch, system in SYSTEMS:
+        update(new_version, source_hash(new_version, os_name, arch), system)
+
+
+if __name__ == "__main__":
+    try:
+        main()
+    except Exception as error:
+        print(f"error: {error}", file=sys.stderr)
+        raise
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 805442134f6b..013c11d84ec0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -367,6 +367,16 @@ with pkgs;
 
   deviceTree = callPackage ../os-specific/linux/device-tree { };
 
+  inherit (callPackage ../servers/ocis-bin { })
+    ocis_5-bin
+    ocis_70-bin
+    ocis_71-bin
+    ocis_72-bin
+    ocis_73-bin
+    ocis_80-bin
+    ocis_81-bin
+    ;
+
   octodns-providers = octodns.providers;
 
   oletools = with python3.pkgs; toPythonApplication oletools;
