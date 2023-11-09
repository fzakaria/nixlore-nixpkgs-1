From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] newlib: always pass --with-newlib
Date: Thu, 09 Nov 2023 00:48:03 +0000
Message-ID: <266364.patch.b72560874ceb@nixpkgs.nixlore.dev>
In-Reply-To: <266364@nixpkgs.nixlore.dev>
References: <266364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266364/commits/b72560874ceb8071bd4a6675b8e39dc39c8c2c88
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/newlib/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
index d162753608bd..49626ab84667 100644
--- a/pkgs/development/misc/newlib/default.nix
+++ b/pkgs/development/misc/newlib/default.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   # flags copied from https://community.arm.com/support-forums/f/compilers-and-libraries-forum/53310/gcc-arm-none-eabi-what-were-the-newlib-compilation-options
   # sort alphabetically
   configureFlags = [
+    "--with-newlib"
     "--host=${stdenv.buildPlatform.config}"
   ] ++ (if !nanoizeNewlib then [
     "--disable-newlib-supplied-syscalls"
