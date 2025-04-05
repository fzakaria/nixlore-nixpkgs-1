From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] html-minifier: remove dangling symlinks
Date: Sat, 05 Apr 2025 23:40:51 +0000
Message-ID: <396447.patch.04520fadfc23@nixpkgs.nixlore.dev>
In-Reply-To: <396447@nixpkgs.nixlore.dev>
References: <396447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396447/commits/04520fadfc23c177beb177504aa6a0267ca59a4e
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/html-minifier/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ht/html-minifier/package.nix b/pkgs/by-name/ht/html-minifier/package.nix
index 81bf3e65fdf8..45d4e247bebb 100644
--- a/pkgs/by-name/ht/html-minifier/package.nix
+++ b/pkgs/by-name/ht/html-minifier/package.nix
@@ -19,6 +19,10 @@ buildNpmPackage rec {
 
   npmFlags = [ "--ignore-scripts" ];
 
+  postInstall = ''
+    find $out/lib/node_modules -xtype l -delete
+  '';
+
   dontNpmBuild = true;
 
   meta = {
