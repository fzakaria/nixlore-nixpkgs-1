From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libieee1284: fix building for non-x86 musl
Date: Fri, 25 Oct 2024 20:02:31 +0000
Message-ID: <351267.patch.8e98a1e8bbe1@nixpkgs.nixlore.dev>
In-Reply-To: <351267@nixpkgs.nixlore.dev>
References: <351267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351267/commits/8e98a1e8bbe1c3c05c625b7410cf71f82c8dde51
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libieee1284/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libieee1284/default.nix b/pkgs/development/libraries/libieee1284/default.nix
index c49e42523137..377d56957123 100644
--- a/pkgs/development/libraries/libieee1284/default.nix
+++ b/pkgs/development/libraries/libieee1284/default.nix
@@ -32,6 +32,11 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--without-python"
+  ] ++ lib.optionals (stdenv.hostPlatform.isMusl && !stdenv.hostPlatform.isx86) [
+    # musl always provides <sys/io.h>, even though the functionality
+    # is x86-specific.
+    # https://www.openwall.com/lists/musl/2024/10/25/2
+    "ac_cv_header_sys_io_h=no"
   ];
 
   prePatch = ''
