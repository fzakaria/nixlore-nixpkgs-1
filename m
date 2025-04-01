From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/72] workflow; update release on tag
Date: Tue, 01 Apr 2025 12:36:37 +0000
Message-ID: <395161.patch.484111c2a2d0@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/484111c2a2d0a134e8c634540eb8ea55f38ec7e8
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 2e3843b8107a..0617381fe9d9 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -56,10 +56,22 @@ jobs:
       with:
         name: wfs-extract-${{matrix.release_name}}
         path: build/${{matrix.configure_preset}}/wfs-extract/Release
-
     - name: Upload wfs-file-injector
       uses: actions/upload-artifact@v2
       with:
         name: wfs-file-injector-${{matrix.release_name}}
         path: build/${{matrix.configure_preset}}/wfs-file-injector/Release
 
+    - name: Prepare Release Windows
+      run: powershell Compress-Archive -Path build\${{matrix.configure_preset}}\wfs-file-injector\Release\wfs-file-injector.exe, build\${{matrix.configure_preset}}\wfs-extract\Release\wfs-extract.exe -DestinationPath wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip
+      if: matrix.platform == 'windows-latest'
+    - name: Prepare Release Linux
+      run: zip -r -j wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip build/${{matrix.configure_preset}}/wfs-file-injector/Release/wfs-file-injector build/${{matrix.configure_preset}}/wfs-extract/Release/wfs-extract
+      if: startsWith(github.ref, 'refs/tags/') && matrix.platform != 'windows-latest'
+
+    - name: Release
+      uses: softprops/action-gh-release@v1
+      if: startsWith(github.ref, 'refs/tags/')
+      with:
+        files: wfs-tools-${{github.ref_name}}-${{matrix.release_name}}.zip
+
