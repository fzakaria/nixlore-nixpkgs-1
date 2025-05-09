From: "Bence Madarasz" <bence.madarasz@platomics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-run: fix dangling symlinks
Date: Fri, 09 May 2025 15:49:29 +0000
Message-ID: <405628.patch.fb8b5fcb314b@nixpkgs.nixlore.dev>
In-Reply-To: <405628@nixpkgs.nixlore.dev>
References: <405628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405628/commits/fb8b5fcb314b98f06b40414f9a2f4982eb8fb9f9
X-GitHub-Login: msbence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-run/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/gi/git-run/package.nix b/pkgs/by-name/gi/git-run/package.nix
index a50242ccef3a..9b08ebf75d51 100644
--- a/pkgs/by-name/gi/git-run/package.nix
+++ b/pkgs/by-name/gi/git-run/package.nix
@@ -20,6 +20,15 @@ buildNpmPackage rec {
   makeCacheWritable = true;
   dontBuild = true;
 
+  postInstall = ''
+    echo "Removing known broken symlinks in node_modules/.bin"
+    rm -f $out/lib/node_modules/${pname}/node_modules/.bin/_mocha
+    rm -f $out/lib/node_modules/${pname}/node_modules/.bin/he
+    rm -f $out/lib/node_modules/${pname}/node_modules/.bin/mkdirp
+    rm -f $out/lib/node_modules/${pname}/node_modules/.bin/mocha
+    rm -f $out/lib/node_modules/${pname}/node_modules/.bin/rimraf
+  '';
+
   meta = {
     description = "Multiple git repository management tool";
     homepage = "https://mixu.net/gr/";
