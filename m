From: "Bence Madarasz" <msbence.kfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-run: fix dangling symlinks
Date: Fri, 09 May 2025 15:59:14 +0000
Message-ID: <405629.patch.57d500a6f7d6@nixpkgs.nixlore.dev>
In-Reply-To: <405629@nixpkgs.nixlore.dev>
References: <405629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405629/commits/57d500a6f7d6f372bcaf41ec9755e4b736cda0f9
X-GitHub-Login: msbence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-run/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/gi/git-run/package.nix b/pkgs/by-name/gi/git-run/package.nix
index a50242ccef3a..5522da1ade2e 100644
--- a/pkgs/by-name/gi/git-run/package.nix
+++ b/pkgs/by-name/gi/git-run/package.nix
@@ -20,6 +20,15 @@ buildNpmPackage rec {
   makeCacheWritable = true;
   dontBuild = true;
 
+  postInstall = ''
+    echo "Removing broken symlinks in node_modules/.bin"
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
