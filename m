From: "Daylin Morgan" <me@dayl.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] nimble: 0-unstable-2024-05-14 -> 0.16.2
Date: Thu, 07 Nov 2024 12:24:56 +0000
Message-ID: <354218.patch.2434ea01e147@nixpkgs.nixlore.dev>
In-Reply-To: <354218@nixpkgs.nixlore.dev>
References: <354218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354218/commits/2434ea01e147626c8542d121f2da1104d4bb25a3
X-GitHub-Login: yadokani389
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimble/lock.json   | 24 +++++++++++++-----------
 pkgs/by-name/ni/nimble/package.nix |  6 +++---
 2 files changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ni/nimble/lock.json b/pkgs/by-name/ni/nimble/lock.json
index 5fe2cca79da1..14fde9f99106 100644
--- a/pkgs/by-name/ni/nimble/lock.json
+++ b/pkgs/by-name/ni/nimble/lock.json
@@ -2,25 +2,27 @@
   "depends": [
     {
       "method": "fetchzip",
+      "path": "/nix/store/6aph9sfwcws7pd2725fwjnibdfrv7qmw-source",
+      "rev": "f8f6bd34bfa3fe12c64b919059ad856a96efcba0",
+      "sha256": "11m1rb6rzk70kvskppf97ddzgf5fnh9crjziqc6hib0jgsm5d615",
+      "srcDir": "src",
+      "url": "https://github.com/nim-lang/checksums/archive/f8f6bd34bfa3fe12c64b919059ad856a96efcba0.tar.gz",
+      "subDir": "",
       "packages": [
         "checksums"
-      ],
-      "path": "/nix/store/z6799507gzbw46lzbi1i8mwm0nbvrvnx-source",
-      "rev": "7ff0b762332d2591bbeb65df9bb86d52ea44ec01",
-      "sha256": "11612prr2wwbx414ip0zjh1fv638dgfvzxfd6v2f432n0wfwhjhj",
-      "srcDir": "src",
-      "url": "https://github.com/nim-lang/checksums/archive/7ff0b762332d2591bbeb65df9bb86d52ea44ec01.tar.gz"
+      ]
     },
     {
       "method": "fetchzip",
-      "packages": [
-        "sat"
-      ],
       "path": "/nix/store/lwg9fm34h5xv0dvxij9r5m2y6pn1zsvx-source",
-      "rev": "a53d9d6e0470f78f8ba14652d981e7bcdbcd579f",
+      "rev": "faf1617f44d7632ee9601ebc13887644925dcc01",
       "sha256": "1dxbc41wbvkpdp6q3qz1r38lpn32447qkkgyh2s12ym6bx4ynni4",
       "srcDir": "src",
-      "url": "https://github.com/nim-lang/sat/archive/a53d9d6e0470f78f8ba14652d981e7bcdbcd579f.tar.gz"
+      "url": "https://github.com/nim-lang/sat/archive/faf1617f44d7632ee9601ebc13887644925dcc01.tar.gz",
+      "subDir": "",
+      "packages": [
+        "sat"
+      ]
     }
   ]
 }
diff --git a/pkgs/by-name/ni/nimble/package.nix b/pkgs/by-name/ni/nimble/package.nix
index 213f621fd866..1854c005b0e9 100644
--- a/pkgs/by-name/ni/nimble/package.nix
+++ b/pkgs/by-name/ni/nimble/package.nix
@@ -10,13 +10,13 @@
 buildNimPackage (
   final: prev: {
     pname = "nimble";
-    version = "0-unstable-2024-05-14";
+    version = "0.16.2";
 
     src = fetchFromGitHub {
       owner = "nim-lang";
       repo = "nimble";
-      rev = "f8bd7b5fa6ea7a583b411b5959b06e6b5eb23667";
-      hash = "sha256-aRDaucD6wOUPtXLIrahvK0vBfurdgFrk+swzqzMA09w=";
+      rev = "v${final.version}";
+      hash = "sha256-MVHf19UbOWk8Zba2scj06PxdYYOJA6OXrVyDQ9Ku6Us=";
     };
 
     lockFile = ./lock.json;
