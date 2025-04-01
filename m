From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/72] Build on MacOS (#17)
Date: Tue, 01 Apr 2025 12:36:49 +0000
Message-ID: <395161.patch.17ddd3abf910@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/17ddd3abf9102ab9b85062ff113c736449ab8192
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml | 27 +++++++++++++++++++++++----
 README.md                   |  2 +-
 vcpkg                       |  2 +-
 wfslib                      |  2 +-
 4 files changed, 26 insertions(+), 7 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index f7ed5be542bc..5ab68c4b093e 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -10,7 +10,7 @@ jobs:
   build:
     strategy:
       matrix:
-        platform: [ubuntu-latest, windows-latest] # macos-latest
+        platform: [ubuntu-latest, windows-latest, macos-latest]
         include:
           - platform: ubuntu-latest
             configure_preset: 'static'
@@ -24,6 +24,13 @@ jobs:
             build_preset: 'windows-static-release'
             release_name: 'windows-x64'
 
+          - platform: macos-latest
+            configure_preset: 'default'
+            build_preset: 'release'
+            release_name: 'macos-x64'
+            cc: '/usr/local/opt/llvm/bin/clang'
+            cxx: '/usr/local/opt/llvm/bin/clang++'
+
     runs-on: ${{matrix.platform}}
 
     steps:
@@ -39,9 +46,21 @@ jobs:
         vcpkgJsonGlob: 'vcpkg.json'
 
     - name: Install requirements
-      run: sudo apt install gcc-11 g++-11 libfuse-dev
+      run: sudo apt install libfuse-dev
       if: matrix.platform == 'ubuntu-latest'
 
+    - name: Install requirements (MacOS)
+      run: |
+           brew update
+           # Temporary fix, see https://github.com/orgs/Homebrew/discussions/3895
+           brew install --overwrite python@3.11
+           brew install llvm
+           brew install macfuse
+           echo "LDFLAGS=-L/usr/local/opt/llvm/lib" >> $GITHUB_ENV
+           echo "CXXFLAGS=-isystem /usr/local/opt/llvm/include" >> $GITHUB_ENV
+      shell: bash
+      if: matrix.platform == 'macos-latest'
+
     - name: Set compiler
       run: |
            echo "CC=${{matrix.cc}}" >> $GITHUB_ENV
@@ -80,9 +99,9 @@ jobs:
     - name: Prepare Release Windows
       run: powershell Compress-Archive -Path build\${{matrix.configure_preset}}\wfs-file-injector\Release\wfs-file-injector.exe, build\${{matrix.configure_preset}}\wfs-extract\Release\wfs-extract.exe, build\${{matrix.configure_preset}}\wfs-info\Release\wfs-info.exe -DestinationPath wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip
       if: startsWith(github.ref, 'refs/tags/') && matrix.platform == 'windows-latest'
-    - name: Prepare Release Linux
+    - name: Prepare Release Linux & MacOS
       run: zip -r -j wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip build/${{matrix.configure_preset}}/wfs-file-injector/Release/wfs-file-injector build/${{matrix.configure_preset}}/wfs-extract/Release/wfs-extract build/${{matrix.configure_preset}}/wfs-fuse/Release/wfs-fuse build/${{matrix.configure_preset}}/wfs-extract/Release/wfs-info
-      if: startsWith(github.ref, 'refs/tags/') && matrix.platform == 'ubuntu-latest'
+      if: startsWith(github.ref, 'refs/tags/') && matrix.platform != 'windows-latest'
 
     - name: Release
       uses: softprops/action-gh-release@v1
diff --git a/README.md b/README.md
index 84cf367266ed..659e68b6303b 100644
--- a/README.md
+++ b/README.md
@@ -127,5 +127,5 @@ xcode-select --install
 [Install Homebrew](https://brew.sh/)  
 ```
 brew install cmake ninja pkg-config
-brew cask install osxfuse
+brew install macfuse
 ```
diff --git a/vcpkg b/vcpkg
index 6f7ffeb18f99..9edb1b8e590c 160000
--- a/vcpkg
+++ b/vcpkg
@@ -1 +1 @@
-Subproject commit 6f7ffeb18f99796233b958aaaf14ec7bd4fb64b2
+Subproject commit 9edb1b8e590cc086563301d735cae4b6e732d2d2
diff --git a/wfslib b/wfslib
index e764fc24e35f..fa95ad9cd0cf 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit e764fc24e35fdcaf7bb476668a8b534c81938dbd
+Subproject commit fa95ad9cd0cfa1783a6d0111d09d0b43a3b80dcb
