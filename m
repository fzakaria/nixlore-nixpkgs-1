From: =?utf-8?q?Thomas_M=C3=BChlbacher?= <tmuehlbacher@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ninja: add `--verbose` to build flags
Date: Sun, 19 May 2024 18:07:04 +0000
Message-ID: <312954.patch.849d82af6cc5@nixpkgs.nixlore.dev>
In-Reply-To: <312954@nixpkgs.nixlore.dev>
References: <312954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312954/commits/849d82af6cc5e331d54ef6b8fc93a539dee27e17
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this makes ninja print out all command invocations, which can be useful
for debugging. at least [Debian] and [Fedora] also include this in their
build logs.

[Debian]: https://salsa.debian.org/debian/debhelper/-/blob/d3bc4c31453aabea565f8991dcbe1d9e1a0fc737/lib/Debian/Debhelper/Buildsystem/ninja.pm#L45
[Fedora]: https://src.fedoraproject.org/rpms/ninja-build/blob/1e9774b06f7dfed8ae150805f02f762c29edc704/f/macros.ninja#_2
---
 pkgs/by-name/ni/ninja/setup-hook.sh | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ni/ninja/setup-hook.sh b/pkgs/by-name/ni/ninja/setup-hook.sh
index 7fa5e4675f39..f83c6f0d29fb 100644
--- a/pkgs/by-name/ni/ninja/setup-hook.sh
+++ b/pkgs/by-name/ni/ninja/setup-hook.sh
@@ -9,6 +9,7 @@ ninjaBuildPhase() {
     fi
 
     local flagsArray=(
+        --verbose
         -j$buildCores
         $ninjaFlags "${ninjaFlagsArray[@]}"
     )
@@ -38,6 +39,7 @@ ninjaCheckPhase() {
         fi
 
         local flagsArray=(
+            --verbose
             -j$buildCores
             $ninjaFlags "${ninjaFlagsArray[@]}"
             $checkTarget
@@ -62,6 +64,7 @@ ninjaInstallPhase() {
 
     # shellcheck disable=SC2086
     local flagsArray=(
+        --verbose
         -j$buildCores
         $ninjaFlags "${ninjaFlagsArray[@]}"
         ${installTargets:-install}
