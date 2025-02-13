From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] crystal: drop pcre dependency from < 1.8
Date: Thu, 13 Feb 2025 14:37:34 +0000
Message-ID: <381772.patch.b19fe47d49d1@nixpkgs.nixlore.dev>
In-Reply-To: <381772@nixpkgs.nixlore.dev>
References: <381772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381772/commits/b19fe47d49d166706d8b5b00a219a7436d85adfa
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 71bc60a727e2..b8f415920c6a 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -20,7 +20,6 @@
 , makeWrapper
 , openssl
 , pcre2
-, pcre
 , pkg-config
 , installShellFiles
 , readline
@@ -152,7 +151,7 @@ let
       nativeBuildInputs = [ binary makeWrapper which pkg-config llvmPackages.llvm installShellFiles ];
       buildInputs = [
         boehmgc
-        (if lib.versionAtLeast version "1.8" then pcre2 else pcre)
+        pcre2
         libevent
         libyaml
         zlib
