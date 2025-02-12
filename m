From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bruno-cli: fix build with noBrokenSymlinks
Date: Wed, 12 Feb 2025 16:31:33 +0000
Message-ID: <381498.patch.ba0743560d49@nixpkgs.nixlore.dev>
In-Reply-To: <381498@nixpkgs.nixlore.dev>
References: <381498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381498/commits/ba0743560d49e11e019c663fdc6541cf673052c1
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bruno-cli/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
index c5203edbfe3a..5540328dcc12 100644
--- a/pkgs/by-name/br/bruno-cli/package.nix
+++ b/pkgs/by-name/br/bruno-cli/package.nix
@@ -51,12 +51,21 @@ buildNpmPackage {
 
     echo "Removing unnecessary files"
     pushd $out/lib/node_modules/usebruno
-    rm -rfv packages/bruno-{app,electron,tests,toml,schema,docs}
-    rm -rfv packages/*/node_modules/typescript
-    rm -rfv node_modules/{next,@next,@tabler,pdfjs-dist,*redux*,*babel*,prettier,@types*,*react*,*graphiql*}
+
+    # packages used by the GUI app, unused by CLI
+    rm -r packages/bruno-{app,electron,tests,toml,schema,docs}
+    rm node_modules/bruno
+    rm node_modules/@usebruno/{app,tests,toml,schema}
+
+    # heavy dependencies that seem to be unused
+    rm -rf node_modules/{@tabler,pdfjs-dist,*redux*,*babel*,prettier,@types*,*react*,*graphiql*}
+    rm -r node_modules/.bin
+
+    # unused file types
     for pattern in '*.map' '*.map.js' '*.ts'; do
-      find . -type f -name "$pattern" -exec rm -v {} +
+      find . -type f -name "$pattern" -exec rm {} +
     done
+
     popd
     echo "Removed unnecessary files"
   '';
