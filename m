From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radsecproxy: 1.9.3 -> 1.11.1
Date: Sun, 23 Feb 2025 08:08:58 +0000
Message-ID: <384455.patch.632752e9d630@nixpkgs.nixlore.dev>
In-Reply-To: <384455@nixpkgs.nixlore.dev>
References: <384455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384455/commits/632752e9d630c9267c81f7eb6fb1004b7f3715db
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radsecproxy/package.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ra/radsecproxy/package.nix b/pkgs/by-name/ra/radsecproxy/package.nix
index a6b0b40cc141..6e71cd3ff315 100644
--- a/pkgs/by-name/ra/radsecproxy/package.nix
+++ b/pkgs/by-name/ra/radsecproxy/package.nix
@@ -9,32 +9,33 @@
 
 stdenv.mkDerivation rec {
   pname = "radsecproxy";
-  version = "1.9.3";
+  version = "1.11.1";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-4w5aQIh3loHrxFGhWt6pW2jgj/JuqQSYmNsnAkEuKoI=";
+    owner = "radsecproxy";
+    repo = "radsecproxy";
+    tag = version;
+    hash = "sha256-2+NDcz2RGRa30+XXS/PT5rjjKJYEnibYY3mVWjDv7Jk=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
+
   buildInputs = [
     openssl
     nettle
   ];
 
   configureFlags = [
-    "--with-ssl=${openssl.dev}"
+    "--with-openssl=${openssl.dev}"
     "--sysconfdir=/etc"
     "--localstatedir=/var"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://radsecproxy.github.io/";
     description = "Generic RADIUS proxy that supports both UDP and TLS (RadSec) RADIUS transports";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ sargon ];
-    platforms = with platforms; linux;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sargon ];
+    platforms = with lib.platforms; linux;
   };
 }
