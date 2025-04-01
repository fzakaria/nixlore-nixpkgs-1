From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/72] fix macOS precompiled binaries (#34)
Date: Tue, 01 Apr 2025 12:37:12 +0000
Message-ID: <395161.patch.2e8b8f2af2a7@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/2e8b8f2af2a751ff6c40e1d0dee4e11ef9b03f4a
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* try to fix macos build

* ref

* update readme

* ref
---
 .github/workflows/build.yml |  4 ----
 README.md                   | 15 ++++++++++++---
 wfslib                      |  2 +-
 3 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 6c0bb4d6ccd2..d932eeffaa22 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -72,8 +72,6 @@ jobs:
           rm /usr/local/bin/python3-config || true
           brew install llvm
           brew install macfuse
-          echo "LDFLAGS=-L/usr/local/opt/llvm/lib" >> $GITHUB_ENV
-          echo "CXXFLAGS=-isystem /usr/local/opt/llvm/include" >> $GITHUB_ENV
         shell: bash
         if: matrix.platform == 'macos-13'
 
@@ -82,8 +80,6 @@ jobs:
           brew update
           brew install llvm
           brew install macfuse
-          echo "LDFLAGS=-L/opt/homebrew/opt/llvm/lib" >> $GITHUB_ENV
-          echo "CXXFLAGS=-isystem /opt/homebrew/opt/llvm/include" >> $GITHUB_ENV
         shell: bash
         if: matrix.platform == 'macos-14'
 
diff --git a/README.md b/README.md
index c14170bc302e..4f7eb7bb343a 100644
--- a/README.md
+++ b/README.md
@@ -137,16 +137,25 @@ You can just open the wfs-tools directory with Visual Studio and build the proje
 
 ### Linux
 ```
-sudo apt-get install git g++ cmake ninja-build pkg-config libfuse-dev zip
+sudo apt-get install git g++ cmake ninja-build libfuse-dev zip
 ```
 
 ### Mac OS X
+Currently only LLVM is supported
 Install Xcode command line tools:
 ```
 xcode-select --install
 ```
 [Install Homebrew](https://brew.sh/)  
 ```
-brew install cmake ninja pkg-config
-brew install macfuse
+brew install cmake ninja llvm macfus
+```
+Build using the installled llvm:
+```
+# For x86-64
+export CC=/usr/local/opt/llvm/bin/clang
+export CXX=/usr/local/opt/llvm/bin/clang++
+# For arm
+export CC=/opt/homebrew/opt/llvm/bin/clang
+export CXX=/opt/homebrew/opt/llvm/bin/clang++
 ```
diff --git a/wfslib b/wfslib
index 5c1a0591e387..184baf87230a 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit 5c1a0591e38780e709ad9073106ed89e231b76b5
+Subproject commit 184baf87230adcb65dece8d6e243f89a6a303262
