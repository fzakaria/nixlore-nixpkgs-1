From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tup: Fix static build
Date: Sat, 28 Jun 2025 23:07:45 +0000
Message-ID: <420878.patch.4f459fd2361b@nixpkgs.nixlore.dev>
In-Reply-To: <420878@nixpkgs.nixlore.dev>
References: <420878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420878/commits/4f459fd2361bc8af059a63b4e39935d994791801
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tup/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tup/package.nix b/pkgs/by-name/tu/tup/package.nix
index 4bccae8ee432..88d66c069e4b 100644
--- a/pkgs/by-name/tu/tup/package.nix
+++ b/pkgs/by-name/tu/tup/package.nix
@@ -38,7 +38,19 @@ stdenv.mkDerivation rec {
   patches = [ ./fusermount-setuid.patch ];
 
   configurePhase = ''
-    substituteInPlace  src/tup/link.sh --replace '`git describe' '`echo ${version}'
+    substituteInPlace  src/tup/link.sh --replace-fail '`git describe' '`echo ${version}'
+
+    for path in Tupfile build.sh src/tup/server/Tupfile ; do
+      substituteInPlace  $path  --replace-fail "pkg-config" "${stdenv.cc.targetPrefix}pkg-config"
+    done
+
+    # Replace "pcre2-config --libs8" => "pkg-config libpcre2-8 --libs".
+    #
+    # There is prefixed pkg-config for cross-compilation, but no prefixed "pcre2-config".
+    for path in Tupfile Tuprules.tup ; do
+      substituteInPlace  $path --replace-fail "pcre2-config" "${stdenv.cc.targetPrefix}pkg-config libpcre2-8 "
+    done
+    substituteInPlace  Tupfile --replace-fail "--libs8" "--libs"
 
     cat << EOF > tup.config
     CONFIG_CC=${stdenv.cc.targetPrefix}cc
