From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] fetchmail_7: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:23:32 +0000
Message-ID: <601311.patch.9df9157a9edd@nixpkgs.nixlore.dev>
In-Reply-To: <601311@nixpkgs.nixlore.dev>
References: <601311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601311/commits/9df9157a9eddde777a5c53a9316786ea218b9fd0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fetchmail_7/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/fetchmail_7/package.nix b/pkgs/by-name/fe/fetchmail_7/package.nix
index 1122eb0f2596..2eed867d0bc3 100644
--- a/pkgs/by-name/fe/fetchmail_7/package.nix
+++ b/pkgs/by-name/fe/fetchmail_7/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitLab,
   openssl,
   python3,
+  bashNonInteractive,
+  libintl,
   autoreconfHook,
   pkg-config,
   bison,
@@ -24,7 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     openssl
     python3
+    bashNonInteractive # Shebang of fetchmailconf
+    libintl # NLS where libc has no gettext
   ];
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -32,7 +38,10 @@ stdenv.mkDerivation (finalAttrs: {
     flex
   ];
 
-  configureFlags = [ "--with-ssl=${openssl.dev}" ];
+  configureFlags = [
+    "--with-ssl=${openssl.dev}"
+    "PYTHON=${lib.getExe python3}"
+  ];
 
   postInstall = ''
     cp -a contrib/. $out/share/fetchmail-contrib
