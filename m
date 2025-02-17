From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreutils: disable VMULL on aarch64 musl
Date: Mon, 17 Feb 2025 09:36:26 +0000
Message-ID: <382786.patch.3ac9893e9df1@nixpkgs.nixlore.dev>
In-Reply-To: <382786@nixpkgs.nixlore.dev>
References: <382786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382786/commits/3ac9893e9df15e97431f10ba82ce3422225c887c
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yikes.
---
 pkgs/tools/misc/coreutils/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index 9e841d6338c9..f87f92363eee 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -154,6 +154,11 @@ stdenv.mkDerivation rec {
     # the shipped configure script doesn't enable nls, but using autoreconfHook
     # does so which breaks the build
     ++ optional stdenv.hostPlatform.isDarwin "--disable-nls"
+    # The VMULL-based CRC implementation produces incorrect results on musl.
+    # https://lists.gnu.org/archive/html/bug-coreutils/2025-02/msg00046.html
+    ++ optional (
+      stdenv.hostPlatform.config == "aarch64-unknown-linux-musl"
+    ) "utils_cv_vmull_intrinsic_exists=no"
     ++ optionals (isCross && stdenv.hostPlatform.libc == "glibc") [
       # TODO(19b98110126fde7cbb1127af7e3fe1568eacad3d): Needed for fstatfs() I
       # don't know why it is not properly detected cross building with glibc.
