From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] xmrig: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:02:19 +0000
Message-ID: <601295.patch.a302c9e284af@nixpkgs.nixlore.dev>
In-Reply-To: <601295@nixpkgs.nixlore.dev>
References: <601295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601295/commits/a302c9e284afff477129e74f74d8d070f8a1e1ed
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmrig/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xm/xmrig/package.nix b/pkgs/by-name/xm/xmrig/package.nix
index 497364768aae..aa40cb2f4f8d 100644
--- a/pkgs/by-name/xm/xmrig/package.nix
+++ b/pkgs/by-name/xm/xmrig/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    substituteAllInPlace src/donate.h
+    substituteInPlace src/donate.h --subst-var donateLevel
   ''
   + lib.optionalString withTls ''
     substituteInPlace cmake/OpenSSL.cmake \
@@ -65,6 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "/sbin/modprobe" "${kmod}/bin/modprobe"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
   ];
