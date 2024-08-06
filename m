From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] bilibili: 1.14.0-1 -> 1.14.0-2; bilibili: unpack with dpkg
Date: Tue, 06 Aug 2024 14:00:45 +0000
Message-ID: <332733.patch.964d6c6fe0ef@nixpkgs.nixlore.dev>
In-Reply-To: <332733@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733/commits/964d6c6fe0efa1c6fde66cf49dc78d1598d05314
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bilibili/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
index 9dc074667674..70a1ab0847a1 100644
--- a/pkgs/by-name/bi/bilibili/package.nix
+++ b/pkgs/by-name/bi/bilibili/package.nix
@@ -3,29 +3,29 @@
   stdenv,
   fetchurl,
   electron,
-  zstd,
+  dpkg,
   makeWrapper,
   commandLineArgs ? "",
 }:
 
 stdenv.mkDerivation rec {
   pname = "bilibili";
-  version = "1.14.0-1";
+  version = "1.14.0-2";
   src = fetchurl {
     url = "https://github.com/msojocs/bilibili-linux/releases/download/v${version}/io.github.msojocs.bilibili_${version}_amd64.deb";
-    hash = "sha256-4+DGL/DNR3wLFUff17OquAM6dOkcsXFNeCqA7ITtCaI=";
+    hash = "sha256-QQMdEpKE7r/fPMaX/yEoaa7KjilhiPMYLRvGPkv1jds=";
   };
 
   unpackPhase = ''
     runHook preUnpack
-
-    ar x $src
-    tar -I ${zstd}/bin/zstd -xvf data.tar.zst
-
+    dpkg -x $src ./
     runHook postUnpack
   '';
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    dpkg
+  ];
 
   installPhase = ''
     runHook preInstall
