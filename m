From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] mairix: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:23:34 +0000
Message-ID: <601311.patch.ae34278ccc65@nixpkgs.nixlore.dev>
In-Reply-To: <601311@nixpkgs.nixlore.dev>
References: <601311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601311/commits/ae34278ccc6535e8f25f33b994d3e779ce876dff
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mairix/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mairix/package.nix b/pkgs/by-name/ma/mairix/package.nix
index 2c7dcbe09e99..e5f1de519e47 100644
--- a/pkgs/by-name/ma/mairix/package.nix
+++ b/pkgs/by-name/ma/mairix/package.nix
@@ -19,11 +19,17 @@ stdenv.mkDerivation {
     hash = "sha256-7SgBbQPuz07eoZJ9km6yYEjkyf2p+BPW1ec0X2X8pKE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    bison
+    flex
+  ];
+
   buildInputs = [
     zlib
     bzip2
-    bison
-    flex
   ];
 
   enableParallelBuilding = true;
