From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] diod: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:26:53 +0000
Message-ID: <601013.patch.b23ce6e03f46@nixpkgs.nixlore.dev>
In-Reply-To: <601013@nixpkgs.nixlore.dev>
References: <601013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601013/commits/b23ce6e03f465974551d9677a63aee5c58f71d66
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diod/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/di/diod/package.nix b/pkgs/by-name/di/diod/package.nix
index 864383c84200..b66bfe7a99f7 100644
--- a/pkgs/by-name/di/diod/package.nix
+++ b/pkgs/by-name/di/diod/package.nix
@@ -42,9 +42,13 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i configure.ac -e '/git describe/c ${finalAttrs.version})'
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    lua # AX_PROG_LUA
   ];
 
   buildInputs = [
