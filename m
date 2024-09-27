From: =?utf-8?q?Jos=C3=A9_Guilherme_Santos_Riberto?= <145349759+ZeGuilherme1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Delete pkgs/by-name/xs/xsstrike directory
Date: Fri, 27 Sep 2024 13:52:31 +0000
Message-ID: <344883.patch.61ca480fa3fe@nixpkgs.nixlore.dev>
In-Reply-To: <344883@nixpkgs.nixlore.dev>
References: <344883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344883/commits/61ca480fa3fe210333effb45dab706fc6695671a
X-GitHub-Login: zeguilherme1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xsstrike/package.nix | 33 ----------------------------
 1 file changed, 33 deletions(-)
 delete mode 100644 pkgs/by-name/xs/xsstrike/package.nix

diff --git a/pkgs/by-name/xs/xsstrike/package.nix b/pkgs/by-name/xs/xsstrike/package.nix
deleted file mode 100644
index 17925d4a6770..000000000000
--- a/pkgs/by-name/xs/xsstrike/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ pkgs ? import <nixpkgs> {} }:
-
-let
-  python3Packages = pkgs.python3Packages;
-in
-pkgs.stdenv.mkDerivation {
-    pname = "xsstrike";
-    version = "3.1.15";
-
-    src = pkgs.fetchFromGitHub {
-        owner = "s0md3v";
-        repo = "XSStrike";
-        rev = "3.1.5";
-        sha256 = "05lbvgq77sgkj671v0yskarima4kqbnbdsip1kxhck5vsm0jiqz1";
-    };
-
-    propagatedBuildInputs = [ 
-        (pkgs.python3.withPackages (pp:[
-            pp.tld
-            pp.requests
-            pp.fuzzywuzzy
-        ]))
-    ];
-
-    installPhase = ''
-        mkdir -p $out/lib/xsstrike
-        cp -r xsstrike.py core db modes plugins $out/lib/xsstrike/
-        mkdir -p $out/bin
-        ln -s $out/lib/xsstrike/xsstrike.py $out/bin/xsstrike
-        chmod +x $out/bin/xsstrike
-    '';
-}
-    
