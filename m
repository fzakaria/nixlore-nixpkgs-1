From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/72] Strip release binaries for linux and macOS (#40)
Date: Tue, 01 Apr 2025 12:37:19 +0000
Message-ID: <395161.patch.a6aa578fe75c@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/a6aa578fe75c5f8a2d7646dc9e5b1686c28832fa
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index b9be78e9b798..16ebd21c2057 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -101,6 +101,16 @@ jobs:
           configurePreset: ${{matrix.configure_preset}}
           buildPreset: ${{matrix.build_preset}}
 
+      - name: Strip binaries
+        run: |
+          strip build/${{matrix.configure_preset}}/wfs-extract/Release/wfs-extract
+          strip build/${{matrix.configure_preset}}/wfs-file-injector/Release/wfs-file-injector
+          strip build/${{matrix.configure_preset}}/wfs-fuse/Release/wfs-fuse
+          strip build/${{matrix.configure_preset}}/wfs-info/Release/wfs-info
+          strip build/${{matrix.configure_preset}}/wfs-reencryptor/Release/wfs-reencryptor
+        shell: bash
+        if: matrix.platform != 'windows-latest'
+  
       - name: Upload wfs-extract
         uses: actions/upload-artifact@v4
         with:
