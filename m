From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/72] fix wfs-fuse upload
Date: Tue, 01 Apr 2025 12:36:48 +0000
Message-ID: <395161.patch.7556a85636ca@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/7556a85636ca78d478079b351e71e581860c8c0c
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 6f93d4d0e5d3..f7ed5be542bc 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -1,6 +1,6 @@
 name: Build
 
-on: 
+on:
   push:
   schedule:
     # Every week
@@ -23,7 +23,7 @@ jobs:
             configure_preset: 'windows-static'
             build_preset: 'windows-static-release'
             release_name: 'windows-x64'
-  
+
     runs-on: ${{matrix.platform}}
 
     steps:
@@ -69,7 +69,7 @@ jobs:
       uses: actions/upload-artifact@v2
       with:
         name: wfs-fuse-${{matrix.release_name}}
-        path: build/${{matrix.configure_preset}}/wfs-extract/Release
+        path: build/${{matrix.configure_preset}}/wfs-fuse/Release
       if: matrix.platform != 'windows-latest'
     - name: Upload wfs-info
       uses: actions/upload-artifact@v2
