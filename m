From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.gto: fix build; set SSL_CERT_FILE
Date: Sun, 09 Feb 2025 20:42:33 +0000
Message-ID: <380720.patch.e6682ef3f668@nixpkgs.nixlore.dev>
In-Reply-To: <380720@nixpkgs.nixlore.dev>
References: <380720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380720/commits/e6682ef3f668726fc71883c96fb6501f0b7ebf64
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gto/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gto/default.nix b/pkgs/development/python-modules/gto/default.nix
index 8ee83e7b84dd..411804fe201c 100644
--- a/pkgs/development/python-modules/gto/default.nix
+++ b/pkgs/development/python-modules/gto/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   entrypoints,
-  fastentrypoints,
   fetchFromGitHub,
   freezegun,
   funcy,
@@ -68,6 +68,9 @@ buildPythonPackage rec {
 
     git config --global user.email "nobody@example.com"
     git config --global user.name "Nobody"
+
+    # _pygit2.GitError: OpenSSL error: failed to load certificates: error:00000000:lib(0)::reason(0)
+    export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
   '';
 
   disabledTests = [
