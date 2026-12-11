From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] atftp: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:05:36 +0000
Message-ID: <600993.patch.8bb6ca9eb3d2@nixpkgs.nixlore.dev>
In-Reply-To: <600993@nixpkgs.nixlore.dev>
References: <600993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600993/commits/8bb6ca9eb3d2cfcaf83c2de0387cdd9bfb7b58a1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atftp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/at/atftp/package.nix b/pkgs/by-name/at/atftp/package.nix
index 6204948caa8a..d55f5d19ee2f 100644
--- a/pkgs/by-name/at/atftp/package.nix
+++ b/pkgs/by-name/at/atftp/package.nix
@@ -26,6 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs .
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     makeWrapper
