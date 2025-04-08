From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] segger-jlink: refactor source.nix and update.py
Date: Tue, 08 Apr 2025 20:42:23 +0000
Message-ID: <397211.patch.412d9bb78f3d@nixpkgs.nixlore.dev>
In-Reply-To: <397211@nixpkgs.nixlore.dev>
References: <397211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397211/commits/412d9bb78f3d274a39d89ccb7624f82dea9519ef
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds parameters necessary to add Darwin sources in a later commit.

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 pkgs/by-name/se/segger-jlink/package.nix |  2 +-
 pkgs/by-name/se/segger-jlink/source.nix  |  8 +++++
 pkgs/by-name/se/segger-jlink/update.py   | 39 +++++++++++-------------
 3 files changed, 27 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/se/segger-jlink/package.nix b/pkgs/by-name/se/segger-jlink/package.nix
index e8fd58074cb4..7b650f71094c 100644
--- a/pkgs/by-name/se/segger-jlink/package.nix
+++ b/pkgs/by-name/se/segger-jlink/package.nix
@@ -20,7 +20,7 @@ let
 
   inherit (source) version;
 
-  url = "https://www.segger.com/downloads/jlink/JLink_Linux_V${version}_${platform.name}.tgz";
+  url = "https://www.segger.com/downloads/jlink/JLink_${platform.os}_V${version}_${platform.name}.${platform.ext}";
 
   src =
     assert
diff --git a/pkgs/by-name/se/segger-jlink/source.nix b/pkgs/by-name/se/segger-jlink/source.nix
index ac8be277d278..161a8f62b99f 100644
--- a/pkgs/by-name/se/segger-jlink/source.nix
+++ b/pkgs/by-name/se/segger-jlink/source.nix
@@ -1,19 +1,27 @@
 {
   version = "810";
   x86_64-linux = {
+    os = "Linux";
     name = "x86_64";
+    ext = "tgz";
     hash = "sha256-cnax7D4T5On356mZrd/waH62IXP6BNSJtCM0rw0RnDo=";
   };
   i686-linux = {
+    os = "Linux";
     name = "i386";
+    ext = "tgz";
     hash = "sha256-ERpzSVK7IxriDTH1wkLsiioqV99fRkMIlg0Pd+V+h7g=";
   };
   aarch64-linux = {
+    os = "Linux";
     name = "arm64";
+    ext = "tgz";
     hash = "sha256-l+mxhK85GnGLKspXeEy2JOJ+fA8DVIr36tLVCBp7MhU=";
   };
   armv7l-linux = {
+    os = "Linux";
     name = "arm";
+    ext = "tgz";
     hash = "sha256-DFIaIq57HQbpur2vep1pO/VDOo913b17x3eWhq4wL40=";
   };
 }
diff --git a/pkgs/by-name/se/segger-jlink/update.py b/pkgs/by-name/se/segger-jlink/update.py
index 73e5e274ab69..8f1e3f0b45bd 100755
--- a/pkgs/by-name/se/segger-jlink/update.py
+++ b/pkgs/by-name/se/segger-jlink/update.py
@@ -5,16 +5,18 @@ import requests
 import subprocess
 
 from bs4 import BeautifulSoup
+from collections import namedtuple
 from pathlib import Path
 from tempfile import NamedTemporaryFile
 from textwrap import indent, dedent
 
 
+Arch = namedtuple('Architecture', ['os', 'name', 'ext'])
 ARCH_MAP = {
-    'x86_64-linux': 'x86_64',
-    'i686-linux': 'i386',
-    'aarch64-linux': 'arm64',
-    'armv7l-linux': 'arm',
+    'x86_64-linux': Arch(os='Linux', name='x86_64', ext='tgz'),
+    'i686-linux': Arch(os='Linux', name='i386', ext='tgz'),
+    'aarch64-linux': Arch(os='Linux', name='arm64', ext='tgz'),
+    'armv7l-linux': Arch(os='Linux', name='arm', ext='tgz'),
 }
 
 
@@ -37,7 +39,11 @@ def find_latest_jlink_version() -> str:
     return version.removeprefix('V').replace('.', '')
 
 
-def nar_hash(url: str) -> str:
+def nar_hash(version: str, arch: Arch) -> str:
+    '''
+    Return the nar hash of 'version' for 'source'.
+    '''
+    url = f"https://www.segger.com/downloads/jlink/JLink_{arch.os}_V{version}_{arch.name}.{arch.ext}"
     try:
         response = requests.post(url, data={'accept_license_agreement': 'accepted'})
         response.raise_for_status()
@@ -56,21 +62,15 @@ def nar_hash(url: str) -> str:
     return output.strip()
 
 
-def calculate_package_hashes(version: str) -> list[tuple[str, str, str]]:
-    result = []
-    for (arch_nix, arch_web) in ARCH_MAP.items():
-        url = f"https://www.segger.com/downloads/jlink/JLink_Linux_V{version}_{arch_web}.tgz";
-        nhash = nar_hash(url)
-        result.append((arch_nix, arch_web, nhash))
-    return result
-
-
-def update_source(version: str, package_hashes: list[tuple[str, str, str]]):
+def update_source(version: str):
     content = f'version = "{version}";\n'
-    for arch_nix, arch_web, nhash in package_hashes:
+    for arch_nix, arch in ARCH_MAP.items():
+        nhash = nar_hash(version, arch)
         content += dedent(f'''
         {arch_nix} = {{
-          name = "{arch_web}";
+          os = "{arch.os}";
+          name = "{arch.name}";
+          ext = "{arch.ext}";
           hash = "{nhash}";
         }};''').strip() + '\n'
 
@@ -81,7 +81,4 @@ def update_source(version: str, package_hashes: list[tuple[str, str, str]]):
 
 
 if __name__ == '__main__':
-    version = find_latest_jlink_version()
-    package_hashes = calculate_package_hashes(version)
-    update_source(version, package_hashes)
-
+    update_source(find_latest_jlink_version())
