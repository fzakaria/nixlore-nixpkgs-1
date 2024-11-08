From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-firmware: fix build when cross-compiling
Date: Fri, 08 Nov 2024 02:11:55 +0000
Message-ID: <354376.patch.f4ae6695ce04@nixpkgs.nixlore.dev>
In-Reply-To: <354376@nixpkgs.nixlore.dev>
References: <354376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354376/commits/f4ae6695ce041145f855a8b0a772f0ea2c10abde
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `findutils` in such a way where `callPackage` cannot splice it to
use the `buildPlatform`'s package-set breaks building `linux-firmware`
when `buildPlatform` != `hostPlatform`. Since `findutils` is already
included in all `stdenv.mkDerivation` calls, we can get rid of pulling
in the different `findutils` and re-use the one that works on
`buildPlatform`.

(cherry picked from commit e33713134923c0f0d593597cd76086c36f4facf4)
---
 pkgs/os-specific/linux/firmware/linux-firmware/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/linux-firmware/default.nix b/pkgs/os-specific/linux/firmware/linux-firmware/default.nix
index a3fa3f511b19..a1e13be4febe 100644
--- a/pkgs/os-specific/linux/firmware/linux-firmware/default.nix
+++ b/pkgs/os-specific/linux/firmware/linux-firmware/default.nix
@@ -1,6 +1,5 @@
 { stdenvNoCC
 , fetchzip
-, findutils
 , lib
 , python3
 , rdfind
@@ -13,7 +12,7 @@ let
   # in a perfectly pristine tree, so we can fake just enough of git to run it.
   gitStub = writeShellScriptBin "git" ''
     if [ "$1" == "ls-files" ]; then
-      ${lib.getExe findutils} -type f -printf "%P\n"
+      find -type f -printf "%P\n"
     else
       echo "Git stub called with unexpected arguments $@" >&2
       exit 1
