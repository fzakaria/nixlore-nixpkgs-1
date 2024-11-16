From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenv/linux: apply default compiler errors from GCC 14
Date: Sat, 16 Nov 2024 19:44:53 +0000
Message-ID: <356545.patch.2bcb63d06ce1@nixpkgs.nixlore.dev>
In-Reply-To: <356545@nixpkgs.nixlore.dev>
References: <356545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356545/commits/2bcb63d06ce16480ead98b7379e6d1f4e103f3fa
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let’s make sure both OSes get an adequate amount of compiler fun this
cycle! This is a version of alyssais’s
<https://github.com/NixOS/nixpkgs/pull/344239> that applies to the Linux
standard environment’s compiler wrapping rather than the versioned GCC
packages themselves.

This is purely a transition mechanism to help us prepare for the GCC
14 update while GCC 14 itself is not yet ready for wide deployment;
it will be reverted before 25.05, whether because it becomes obsolete
thanks to an upgrade to GCC 14 or because we give up on GCC 14 and
deicde to stick with GCC 13 with the vanilla flags.

This approach means that the standard `gcc` will be wrapped correctly,
unlike with the previous PR, achieving the primary goal of the change,
but `gcc13` will remain as it was before. Currently, I believe
the difference between the two is just bootstrapping stage stuff;
it’s a bit weird to me to diverge, especially since there is a
definition of `gcc` in `all-packages.nix` that looks like it ought
to make them equivalent, but it may have the nice property that we
can pin especially stubborn packages to GCC 13 without them getting
the errors (though I am not sure if this is actually true or not,
since I’m not sure how `gcc13Stdenv` actually works).

One downside is that this only applies to Linux, but since this is
essentially meant to be a forcing function to get us to deal with
the errors early, that seems fine.

Source: https://gcc.gnu.org/gcc-14/porting_to.html
Co-authored-by: Alyssa Ross <hi@alyssa.is>
---
 pkgs/stdenv/linux/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index b8111f34e30a..508d8d9c090b 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -573,6 +573,17 @@ in
         inherit lib;
         inherit (self) stdenvNoCC coreutils gnugrep runtimeShell;
         fortify-headers = self.fortify-headers;
+        # In preparation for GCC 14 becoming the default,
+        # backport the new default errors to GCC 13.
+        # TODO: Remove these before 25.05.
+        nixSupport.cc-cflags = lib.optionals (lib.versionAtLeast prevStage.gcc-unwrapped.version "13") [
+          "-Werror=implicit-int"
+          "-Werror=implicit-function-declaration"
+          "-Werror=declaration-missing-parameter-type"
+          "-Werror=return-mismatch"
+          "-Werror=int-conversion"
+          "-Werror=incompatible-pointer-types"
+        ];
       };
     };
     extraNativeBuildInputs = [
