From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] pkgs/stdenv/cross: use the system libc++ by default on Darwin
Date: Tue, 15 Apr 2025 00:41:35 +0000
Message-ID: <398727.patch.9778e3abe542@nixpkgs.nixlore.dev>
In-Reply-To: <398727@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727/commits/9778e3abe542a1c91e583a16e95261e001c88647
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/cross/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index 69ea14be5c83..2c856c99c450 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -117,7 +117,7 @@ lib.init bootStages
               then
                 throw "no C compiler provided for this platform"
               else if crossSystem.isDarwin then
-                buildPackages.llvmPackages.libcxxClang
+                buildPackages.llvmPackages.systemLibcxxClang
               else if crossSystem.useLLVM or false then
                 buildPackages.llvmPackages.clang
               else if crossSystem.useZig or false then
