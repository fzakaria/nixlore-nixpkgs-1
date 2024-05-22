From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] openssl: replace gcc.arch with cpu model
Date: Wed, 22 May 2024 01:45:10 +0000
Message-ID: <313539.patch.e72516fa26fd@nixpkgs.nixlore.dev>
In-Reply-To: <313539@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539/commits/e72516fa26fd68be530c52ba87f271afeb2c8eba
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 3dee6474adee..c9d03f9c1f70 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -162,7 +162,7 @@ let
       # intent was that this would be configured properly automatically,
       # but that doesn't appear to be the case.
       ++ lib.optional stdenv.hostPlatform.isOpenBSD "no-devcryptoeng"
-      ++ lib.optionals (stdenv.hostPlatform.isMips && stdenv.hostPlatform ? gcc.arch) [
+      ++ lib.optionals (stdenv.hostPlatform.isMips && stdenv.hostPlatform ? cpuModel) [
       # This is necessary in order to avoid openssl adding -march
       # flags which ultimately conflict with those added by
       # cc-wrapper.  Openssl assumes that it can scan CFLAGS to
@@ -173,7 +173,7 @@ let
       # The following bogus CFLAGS environment variable triggers the
       # the code above, inhibiting `./Configure` from adding the
       # conflicting flags.
-      "CFLAGS=-march=${stdenv.hostPlatform.gcc.arch}"
+      "CFLAGS=-march=${stdenv.hostPlatform.cpuModel.gnu}"
     ];
 
     makeFlags = [
