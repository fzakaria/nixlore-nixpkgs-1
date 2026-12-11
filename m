From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] srecord: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:36:03 +0000
Message-ID: <601018.patch.d0b8e4680ee3@nixpkgs.nixlore.dev>
In-Reply-To: <601018@nixpkgs.nixlore.dev>
References: <601018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601018/commits/d0b8e4680ee3eb85b2bd27ba4cb9e10a1c0cde75
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srecord/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sr/srecord/package.nix b/pkgs/by-name/sr/srecord/package.nix
index 06efd765cb60..0fdb192f0751 100644
--- a/pkgs/by-name/sr/srecord/package.nix
+++ b/pkgs/by-name/sr/srecord/package.nix
@@ -18,11 +18,17 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1qk75q0k5vzmm3932q9hqz2gp8n9rrdfjacsswxc02656f3l3929";
   };
 
-  buildInputs = [
-    boost
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
     libtool
     groff
-    ghostscript
+    ghostscript # ps2pdf
+  ];
+
+  buildInputs = [
+    boost
     libgcrypt
   ];
 
