From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/72] Add macos-arm64 build (#25)
Date: Tue, 01 Apr 2025 12:36:55 +0000
Message-ID: <395161.patch.5e3684c44ee3@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/5e3684c44ee3317ab78441ec8143eba06ed2163b
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml | 28 ++++++++++++++++++++++++----
 wfslib                      |  2 +-
 2 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 16b253b16ce1..3ea6ea45509d 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -2,6 +2,9 @@ name: Build
 
 on:
   push:
+    branches:
+      - master
+  pull_request:
   schedule:
     # Every week
     - cron: "0 0 * * 0"
@@ -10,7 +13,7 @@ jobs:
   build:
     strategy:
       matrix:
-        platform: [ubuntu-latest, windows-latest, macos-13]
+        platform: [ubuntu-latest, windows-latest, macos-13, macos-14]
         include:
           - platform: ubuntu-latest
             configure_preset: "static"
@@ -31,6 +34,13 @@ jobs:
             cc: "/usr/local/opt/llvm/bin/clang"
             cxx: "/usr/local/opt/llvm/bin/clang++"
 
+          - platform: macos-14
+            configure_preset: "default"
+            build_preset: "release"
+            release_name: "macos-arm64"
+            cc: "/opt/homebrew/opt/llvm/bin/clang"
+            cxx: "/opt/homebrew/opt/llvm/bin/clang++"
+
     runs-on: ${{matrix.platform}}
 
     steps:
@@ -65,6 +75,16 @@ jobs:
         shell: bash
         if: matrix.platform == 'macos-13'
 
+      - name: Install requirements (MacOS arm64)
+        run: |
+          brew update
+          brew install llvm
+          brew install macfuse
+          echo "LDFLAGS=-L/opt/homebrew/opt/llvm/lib" >> $GITHUB_ENV
+          echo "CXXFLAGS=-isystem /opt/homebrew/opt/llvm/include" >> $GITHUB_ENV
+        shell: bash
+        if: matrix.platform == 'macos-14'
+
       - name: Set compiler
         run: |
           echo "CC=${{matrix.cc}}" >> $GITHUB_ENV
@@ -102,13 +122,13 @@ jobs:
 
       - name: Prepare Release Windows
         run: powershell Compress-Archive -Path build\${{matrix.configure_preset}}\wfs-file-injector\Release\wfs-file-injector.exe, build\${{matrix.configure_preset}}\wfs-extract\Release\wfs-extract.exe, build\${{matrix.configure_preset}}\wfs-info\Release\wfs-info.exe -DestinationPath wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip
-        if: startsWith(github.ref, 'refs/tags/') && matrix.platform == 'windows-latest'
+        if: github.event_name == 'push' && startsWith(github.ref, 'refs/tags/') && matrix.platform == 'windows-latest'
       - name: Prepare Release Linux & MacOS
         run: zip -r -j wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip build/${{matrix.configure_preset}}/wfs-file-injector/Release/wfs-file-injector build/${{matrix.configure_preset}}/wfs-extract/Release/wfs-extract build/${{matrix.configure_preset}}/wfs-fuse/Release/wfs-fuse build/${{matrix.configure_preset}}/wfs-extract/Release/wfs-info
-        if: startsWith(github.ref, 'refs/tags/') && matrix.platform != 'windows-latest'
+        if: github.event_name == 'push' && startsWith(github.ref, 'refs/tags/') && matrix.platform != 'windows-latest'
 
       - name: Release
         uses: softprops/action-gh-release@v1
-        if: startsWith(github.ref, 'refs/tags/')
+        if: github.event_name == 'push' && startsWith(github.ref, 'refs/tags/')
         with:
           files: wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip
diff --git a/wfslib b/wfslib
index c0e97e63a49d..34c77844a85e 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit c0e97e63a49d74f804e1a4caafe866484dd797b0
+Subproject commit 34c77844a85e951c2ecc49c5f09af2d52e3a45c5
