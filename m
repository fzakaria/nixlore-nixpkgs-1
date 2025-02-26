From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] fwupd: use libredirect.hook
Date: Wed, 26 Feb 2025 15:29:52 +0000
Message-ID: <385277.patch.16ac89e7ab54@nixpkgs.nixlore.dev>
In-Reply-To: <385277@nixpkgs.nixlore.dev>
References: <385277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385277/commits/16ac89e7ab543c62d1e1edb0137de43e245599dc
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fw/fwupd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index e62ec1da3f04..7468ee58c715 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -317,6 +317,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [
     polkit
+    libredirect.hook
   ];
 
   preCheck = ''
@@ -324,7 +325,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     echo "12345678901234567890123456789012" > machine-id
     export NIX_REDIRECTS=/etc/machine-id=$(realpath machine-id) \
-    LD_PRELOAD=${libredirect}/lib/libredirect.so
   '';
 
   postInstall = ''
