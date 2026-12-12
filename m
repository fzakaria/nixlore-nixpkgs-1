From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] fetchmail: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:23:31 +0000
Message-ID: <601311.patch.9a777725f225@nixpkgs.nixlore.dev>
In-Reply-To: <601311@nixpkgs.nixlore.dev>
References: <601311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601311/commits/9a777725f225b5625ef744d2255efec9bc02e4ad
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fetchmail/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/fetchmail/package.nix b/pkgs/by-name/fe/fetchmail/package.nix
index 8b4e96b3494d..b7c6773d0b14 100644
--- a/pkgs/by-name/fe/fetchmail/package.nix
+++ b/pkgs/by-name/fe/fetchmail/package.nix
@@ -5,6 +5,7 @@
   openssl,
   python3,
   pkg-config,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,11 +20,19 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     openssl
     python3
+    bashNonInteractive # Shebang of fetchmailconf
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ pkg-config ];
 
-  configureFlags = [ "--with-ssl=${openssl.dev}" ];
+  configureFlags = [
+    "--with-ssl=${openssl.dev}"
+    # Python for fetchmailconf, otherwise searched in PATH
+    "PYTHON=${python3.interpreter}"
+  ];
 
   meta = {
     homepage = "https://www.fetchmail.info/";
