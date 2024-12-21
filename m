From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.dnspython: don't run tests that connect to internet
Date: Sat, 21 Dec 2024 16:00:25 +0000
Message-ID: <367142.patch.4bd2716b3a6e@nixpkgs.nixlore.dev>
In-Reply-To: <367142@nixpkgs.nixlore.dev>
References: <367142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367142/commits/4bd2716b3a6eeb3e0cecd5ee6e742ee262dd179c
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dnspython/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
index fa2a2565e916..a41087b49d6e 100644
--- a/pkgs/development/python-modules/dnspython/default.nix
+++ b/pkgs/development/python-modules/dnspython/default.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   lib,
   aioquic,
   buildPythonPackage,
@@ -55,6 +56,11 @@ buildPythonPackage rec {
 
   checkInputs = [ cacert ] ++ optional-dependencies.DNSSEC;
 
+  # don't run live tests
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NO_INTERNET = 1;
+  };
+
   disabledTests = [
     # dns.exception.SyntaxError: protocol not found
     "test_misc_good_WKS_text"
