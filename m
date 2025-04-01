From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/72] update gcc/clang versions
Date: Tue, 01 Apr 2025 12:36:31 +0000
Message-ID: <395161.patch.f0baca48712f@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/f0baca48712fdc934237b64cbadd38cecdc428c8
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml | 16 ++++++++++++++++
 README.md                   |  2 +-
 wfslib                      |  2 +-
 3 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 730c5efcc149..83fef704704e 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -19,6 +19,22 @@ jobs:
     - name: Run vcpkg
       uses: lukka/run-vcpkg@v10
 
+    - name: Update gcc
+      run: |
+           sudo apt update
+           sudo apt install gcc-11 g++-11
+           echo "CC=gcc-11" >> $GITHUB_ENV
+           echo "CXX=g++-11" >> $GITHUB_ENV
+      shell: bash
+      if: matrix.platform == 'ubuntu-latest'
+
+    - name: Set clang
+      run: |
+           echo "CC=/usr/local/opt/llvm/bin/clang" >> $GITHUB_ENV
+           echo "CXX=/usr/local/opt/llvm/bin/clang++" >> $GITHUB_ENV
+      shell: bash
+      if: matrix.platform == 'macos-latest'
+
     - name: Run cmake
       uses: lukka/run-cmake@v10
       with:
diff --git a/README.md b/README.md
index 37a9cd181e6b..24f6a6f1d9eb 100644
--- a/README.md
+++ b/README.md
@@ -91,7 +91,7 @@ sudo wfs-fuse /dev/sdb /mnt --otp otp.bin --seeprom seeprom.bin -o default_permi
 
 ## Build
 Requirements:
-* C/C++ building environment
+* Visual Studio 2022 / GCC 12+ / LLVM 13+
 * CMake 3.20+
 * Ninja
 
diff --git a/wfslib b/wfslib
index 6ea4555f2f9e..a30a3badbfca 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit 6ea4555f2f9e3a12c60e61eee8f0ec87c98168bd
+Subproject commit a30a3badbfca5752b4a12dd32816598ac19e2dcf
