From: =?utf-8?q?Jos=C3=A9_Guilherme_Santos_Riberto?= <145349759+ZeGuilherme1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Create package.nix
Date: Fri, 27 Sep 2024 13:52:30 +0000
Message-ID: <344883.patch.b3195e9dce93@nixpkgs.nixlore.dev>
In-Reply-To: <344883@nixpkgs.nixlore.dev>
References: <344883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344883/commits/b3195e9dce93d7702cccc46e1c1b35a16e08080e
X-GitHub-Login: zeguilherme1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XSStrike Package for Nix
---
 pkgs/by-name/xs/xsstrike/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/xs/xsstrike/package.nix

diff --git a/pkgs/by-name/xs/xsstrike/package.nix b/pkgs/by-name/xs/xsstrike/package.nix
new file mode 100644
index 000000000000..17925d4a6770
--- /dev/null
+++ b/pkgs/by-name/xs/xsstrike/package.nix
@@ -0,0 +1,33 @@
+{ pkgs ? import <nixpkgs> {} }:
+
+let
+  python3Packages = pkgs.python3Packages;
+in
+pkgs.stdenv.mkDerivation {
+    pname = "xsstrike";
+    version = "3.1.15";
+
+    src = pkgs.fetchFromGitHub {
+        owner = "s0md3v";
+        repo = "XSStrike";
+        rev = "3.1.5";
+        sha256 = "05lbvgq77sgkj671v0yskarima4kqbnbdsip1kxhck5vsm0jiqz1";
+    };
+
+    propagatedBuildInputs = [ 
+        (pkgs.python3.withPackages (pp:[
+            pp.tld
+            pp.requests
+            pp.fuzzywuzzy
+        ]))
+    ];
+
+    installPhase = ''
+        mkdir -p $out/lib/xsstrike
+        cp -r xsstrike.py core db modes plugins $out/lib/xsstrike/
+        mkdir -p $out/bin
+        ln -s $out/lib/xsstrike/xsstrike.py $out/bin/xsstrike
+        chmod +x $out/bin/xsstrike
+    '';
+}
+    
