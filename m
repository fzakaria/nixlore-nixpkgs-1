From: "Daylin Morgan" <me@dayl.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimble: 0.16.2 -> 0.16.3
Date: Fri, 22 Nov 2024 23:47:43 +0000
Message-ID: <358276.patch.b4f62c2ddd77@nixpkgs.nixlore.dev>
In-Reply-To: <358276@nixpkgs.nixlore.dev>
References: <358276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358276/commits/b4f62c2ddd77ed2b9fd9b2004a993a0769a61940
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimble/lock.json   | 28 ----------------------------
 pkgs/by-name/ni/nimble/package.nix |  7 +++----
 2 files changed, 3 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nimble/lock.json

diff --git a/pkgs/by-name/ni/nimble/lock.json b/pkgs/by-name/ni/nimble/lock.json
deleted file mode 100644
index 14fde9f99106..000000000000
--- a/pkgs/by-name/ni/nimble/lock.json
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  "depends": [
-    {
-      "method": "fetchzip",
-      "path": "/nix/store/6aph9sfwcws7pd2725fwjnibdfrv7qmw-source",
-      "rev": "f8f6bd34bfa3fe12c64b919059ad856a96efcba0",
-      "sha256": "11m1rb6rzk70kvskppf97ddzgf5fnh9crjziqc6hib0jgsm5d615",
-      "srcDir": "src",
-      "url": "https://github.com/nim-lang/checksums/archive/f8f6bd34bfa3fe12c64b919059ad856a96efcba0.tar.gz",
-      "subDir": "",
-      "packages": [
-        "checksums"
-      ]
-    },
-    {
-      "method": "fetchzip",
-      "path": "/nix/store/lwg9fm34h5xv0dvxij9r5m2y6pn1zsvx-source",
-      "rev": "faf1617f44d7632ee9601ebc13887644925dcc01",
-      "sha256": "1dxbc41wbvkpdp6q3qz1r38lpn32447qkkgyh2s12ym6bx4ynni4",
-      "srcDir": "src",
-      "url": "https://github.com/nim-lang/sat/archive/faf1617f44d7632ee9601ebc13887644925dcc01.tar.gz",
-      "subDir": "",
-      "packages": [
-        "sat"
-      ]
-    }
-  ]
-}
diff --git a/pkgs/by-name/ni/nimble/package.nix b/pkgs/by-name/ni/nimble/package.nix
index 1854c005b0e9..e059d8bdf249 100644
--- a/pkgs/by-name/ni/nimble/package.nix
+++ b/pkgs/by-name/ni/nimble/package.nix
@@ -10,17 +10,16 @@
 buildNimPackage (
   final: prev: {
     pname = "nimble";
-    version = "0.16.2";
+    version = "0.16.3";
 
     src = fetchFromGitHub {
       owner = "nim-lang";
       repo = "nimble";
       rev = "v${final.version}";
-      hash = "sha256-MVHf19UbOWk8Zba2scj06PxdYYOJA6OXrVyDQ9Ku6Us=";
+      hash = "sha256-1tO/6sKPjmu9B6/cF00DeY/mnUHi2Y+hTEZ3WCqKoGw=";
+      fetchSubmodules = true;
     };
 
-    lockFile = ./lock.json;
-
     nativeBuildInputs = [ makeWrapper ];
     buildInputs = [ openssl ];
 
