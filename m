From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fastnetmon-advanced: 2.0.363 -> 2.0.367
Date: Fri, 25 Oct 2024 09:05:43 +0000
Message-ID: <351123.patch.d458ee715751@nixpkgs.nixlore.dev>
In-Reply-To: <351123@nixpkgs.nixlore.dev>
References: <351123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351123/commits/d458ee7157517244ef6dc310709399b08a4bf1df
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change-Id: Ic89f3e168df4b5e62e2c8c20f451daac2b383ebc
---
 pkgs/servers/fastnetmon-advanced/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/servers/fastnetmon-advanced/default.nix b/pkgs/servers/fastnetmon-advanced/default.nix
index ab655bca526c..a20a14bed3b5 100644
--- a/pkgs/servers/fastnetmon-advanced/default.nix
+++ b/pkgs/servers/fastnetmon-advanced/default.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "fastnetmon-advanced";
-  version = "2.0.363";
+  version = "2.0.367";
 
   src = fetchurl {
     url = "https://repo.fastnetmon.com/fastnetmon_ubuntu_jammy/pool/fastnetmon/f/fastnetmon/fastnetmon_${version}_amd64.deb";
-    hash = "sha256-2AKUNPQ7OzuYOolJHwTnWHzB4Qpwun/77+dFCN/cE98=";
+    hash = "sha256-D/4kkT6ehEmlfRUeP1uLuO/hd9ZrMBJSKF5DKYXOPxs=";
   };
 
   nativeBuildInputs = [
@@ -27,18 +27,8 @@ stdenv.mkDerivation rec {
     ar xf $src
     tar xf data.tar.xz
 
-    # both clickhouse 2.0.0 and 2.3.0 libs are included, without versioning it will by
-    # default choose the first it finds, but we need 2.3.0 otherwise the fastnetmon
-    # binary will be missing symbols
-    rm -r opt/fastnetmon/libraries/libclickhouse_2_0_0
-
     # unused libraries, which have additional dependencies
     rm opt/fastnetmon/libraries/gcc1210/lib/libgccjit.so.0.0.1
-    rm opt/fastnetmon/libraries/poco_1_10_0/lib/libPocoCryptod.so.70
-    rm opt/fastnetmon/libraries/poco_1_10_0/lib/libPocoCrypto.so.70
-    rm opt/fastnetmon/libraries/poco_1_10_0/lib/libPocoJWTd.so.70
-    rm opt/fastnetmon/libraries/poco_1_10_0/lib/libPocoJWT.so.70
-    rm opt/fastnetmon/libraries/wkhtmltopdf-0.12.3/wkhtmltox/lib/libwkhtmltox.so.0.12.3
   '';
 
   installPhase = ''
