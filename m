From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/72] update github actions
Date: Tue, 01 Apr 2025 12:37:07 +0000
Message-ID: <395161.patch.84a8732dec5d@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/84a8732dec5d0ec98e1146bf64b0657d45475083
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml | 14 +++++++-------
 wfslib                      |  2 +-
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index a0d640da73e4..6c0bb4d6ccd2 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -46,14 +46,14 @@ jobs:
     runs-on: ${{matrix.platform}}
 
     steps:
-      - uses: actions/checkout@v2
+      - uses: actions/checkout@v4
         with:
           submodules: "true"
 
       - uses: lukka/get-cmake@latest
 
       - name: Run vcpkg
-        uses: lukka/run-vcpkg@v10
+        uses: lukka/run-vcpkg@v11
         with:
           vcpkgJsonGlob: "vcpkg.json"
 
@@ -101,28 +101,28 @@ jobs:
           buildPreset: ${{matrix.build_preset}}
 
       - name: Upload wfs-extract
-        uses: actions/upload-artifact@v2
+        uses: actions/upload-artifact@v4
         with:
           name: wfs-extract-${{matrix.release_name}}
           path: build/${{matrix.configure_preset}}/wfs-extract/Release
       - name: Upload wfs-file-injector
-        uses: actions/upload-artifact@v2
+        uses: actions/upload-artifact@v4
         with:
           name: wfs-file-injector-${{matrix.release_name}}
           path: build/${{matrix.configure_preset}}/wfs-file-injector/Release
       - name: Upload wfs-fuse
-        uses: actions/upload-artifact@v2
+        uses: actions/upload-artifact@v4
         with:
           name: wfs-fuse-${{matrix.release_name}}
           path: build/${{matrix.configure_preset}}/wfs-fuse/Release
         if: matrix.platform != 'windows-latest'
       - name: Upload wfs-info
-        uses: actions/upload-artifact@v2
+        uses: actions/upload-artifact@v4
         with:
           name: wfs-info-${{matrix.release_name}}
           path: build/${{matrix.configure_preset}}/wfs-info/Release
       - name: Upload wfs-reencryptor
-        uses: actions/upload-artifact@v2
+        uses: actions/upload-artifact@v4
         with:
           name: wfs-reencryptor-${{matrix.release_name}}
           path: build/${{matrix.configure_preset}}/wfs-reencryptor/Release
diff --git a/wfslib b/wfslib
index cd283b4bada4..12c50e9d2b47 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit cd283b4bada48f823049f8e49b9c381eb80e1291
+Subproject commit 12c50e9d2b47ddde2febba02e630cb1a2cb153cb
