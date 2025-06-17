From: "wucke13" <wucke13+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kexec-tools: fix build on ppc64-gnuabielfv1
Date: Tue, 17 Jun 2025 19:50:47 +0000
Message-ID: <417638.patch.af4df44b4acc@nixpkgs.nixlore.dev>
In-Reply-To: <417638@nixpkgs.nixlore.dev>
References: <417638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417638/commits/af4df44b4acc985a2081073447aed17d967716e1
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At some point someone inserted a patch that hardcodes the package to
`abielfv2`, but we do discern between both `abielfv1` and `abielfv2` in
the nixpkgs. This commit makes the abielfv2 patch get only applied if
the `hostPlatform` abi indeed is `abielfv2`.

Signed-off-by: wucke13 <wucke13+github@gmail.com>
---
 pkgs/by-name/ke/kexec-tools/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ke/kexec-tools/package.nix b/pkgs/by-name/ke/kexec-tools/package.nix
index 13d3f55f1f40..aedc57ede2ab 100644
--- a/pkgs/by-name/ke/kexec-tools/package.nix
+++ b/pkgs/by-name/ke/kexec-tools/package.nix
@@ -22,12 +22,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-io81Ddxm4ckFo6tSWn6bqWyB4E5w72k5ewFVtnuSLDE=";
   };
 
-  patches = [
-    # Use ELFv2 ABI on ppc64be
+  patches =
+    # Use ELFv2 ABI on ppc64be if hostPlatform requires it
+    lib.optional (stdenv.hostPlatform.isPower64 && (stdenv.hostPlatform.parsed.abi.abi or "") == "elfv2")
     (fetchpatch {
       url = "https://raw.githubusercontent.com/void-linux/void-packages/6c1192cbf166698932030c2e3de71db1885a572d/srcpkgs/kexec-tools/patches/ppc64-elfv2.patch";
       sha256 = "19wzfwb0azm932v0vhywv4221818qmlmvdfwpvvpfyw4hjsc2s1l";
-    })
+    }) ++ [
     # Fix for static builds, will likely be removable on the next release
     (fetchpatch {
       url = "https://git.kernel.org/pub/scm/utils/kernel/kexec/kexec-tools.git/patch/?id=daa29443819d3045338792b5ba950ed90e79d7a5";
