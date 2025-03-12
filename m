From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wmutils-libwm: 1.0 -> 1.3
Date: Wed, 12 Mar 2025 20:50:05 +0000
Message-ID: <389353.patch.365e35ea2535@nixpkgs.nixlore.dev>
In-Reply-To: <389353@nixpkgs.nixlore.dev>
References: <389353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389353/commits/365e35ea25352f6d0ed9b3448398ea0a3b94935a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wm/wmutils-libwm/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/wm/wmutils-libwm/package.nix b/pkgs/by-name/wm/wmutils-libwm/package.nix
index 723e78772e88..39ed3f337435 100644
--- a/pkgs/by-name/wm/wmutils-libwm/package.nix
+++ b/pkgs/by-name/wm/wmutils-libwm/package.nix
@@ -3,28 +3,32 @@
   stdenv,
   fetchFromGitHub,
   libxcb,
+  xcb-util-cursor,
 }:
 
 stdenv.mkDerivation rec {
   pname = "wmutils-libwm";
-  version = "1.0";
+  version = "1.3";
 
   src = fetchFromGitHub {
     owner = "wmutils";
     repo = "libwm";
-    rev = "v${version}";
-    sha256 = "1lpbqrilhffpzc0b7vnp08jr1wr96lndwc7y0ck8hlbzlvm662l0";
+    tag = "v${version}";
+    hash = "sha256-ROWRgTn33c5gH4ZdkwZ05rRg/Z9e2NppAQSNExSGZ4s=";
   };
 
-  buildInputs = [ libxcb ];
+  buildInputs = [
+    libxcb
+    xcb-util-cursor
+  ];
 
   installFlags = [ "PREFIX=$(out)" ];
 
-  meta = with lib; {
+  meta = {
     description = "Small library for X window manipulation";
     homepage = "https://github.com/wmutils/libwm";
-    license = licenses.isc;
-    maintainers = with maintainers; [ bhougland ];
-    platforms = platforms.unix;
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ bhougland ];
+    platforms = lib.platforms.unix;
   };
 }
