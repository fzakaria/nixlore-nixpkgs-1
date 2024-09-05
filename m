From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcap: remove attr dependency
Date: Thu, 05 Sep 2024 16:13:28 +0000
Message-ID: <339835.patch.6367d1ff84bf@nixpkgs.nixlore.dev>
In-Reply-To: <339835@nixpkgs.nixlore.dev>
References: <339835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339835/commits/6367d1ff84bfa5f6cea7d458c26d1d271828a995
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libcap hasn't used attr since commit 85f38a5 ("Drop use of libattr for
our trivial use case of kernel API.").

Because it was propagated, we have to be careful about packages that
depended on it indirectly.  To mitigate this, I've tested building
every direct dependency of libcap.  The only one I found that was
missing an attr dependency of its own was bfs.
---
 pkgs/os-specific/linux/libcap/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/libcap/default.nix b/pkgs/os-specific/linux/libcap/default.nix
index fdeae8dc651c..0ff290122945 100644
--- a/pkgs/os-specific/linux/libcap/default.nix
+++ b/pkgs/os-specific/linux/libcap/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, buildPackages, fetchurl, attr, runtimeShell
+{ stdenv, lib, buildPackages, fetchurl, runtimeShell
 , usePam ? !isStatic, pam ? null
 , isStatic ? stdenv.hostPlatform.isStatic
 
@@ -33,8 +33,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = lib.optional usePam pam;
 
-  propagatedBuildInputs = [ attr ];
-
   makeFlags = [
     "lib=lib"
     "PAM_CAP=${if usePam then "yes" else "no"}"
