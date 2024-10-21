From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binutils: make patches unconditional
Date: Mon, 21 Oct 2024 18:09:40 +0000
Message-ID: <350297.patch.72413bfe89d7@nixpkgs.nixlore.dev>
In-Reply-To: <350297@nixpkgs.nixlore.dev>
References: <350297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350297/commits/72413bfe89d7499f0b9aa1b9e5cb6a93485a6c7d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin patch was always supposed to be unconditional, and neither
of these patches should have any effect when applied to other targets.
Conditional application should be avoided where possible as it makes
it very easy to miss when a patch needs to be updated.
---
 .../tools/misc/binutils/default.nix            | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 1e465654badd..4d90fa66ea7d 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -72,18 +72,18 @@ stdenv.mkDerivation (finalAttrs: {
     # not need to know binutils' BINDIR at all. It's an absolute path
     # where libraries are stored.
     ./plugins-no-BINDIR.patch
-  ] ++ lib.optionals hostPlatform.isDarwin [
-    # Note: Conditional to avoid Linux rebuilds on staging-next. Remove the conditional with the next update.
+
     # ld64 needs `-undefined dynamic_lookup` to link `libctf-nobfd.dylib`, but the Darwin
     # version detection in `libtool.m4` fails to detect the Darwin version correctly.
     ./0001-libtool.m4-update-macos-version-detection-block.patch
-  ]
-  # Adds AVR-specific options to "size" for compatibility with Atmel's downstream distribution
-  # Patch from arch-community
-  # https://github.com/archlinux/svntogit-community/blob/c8d53dd1734df7ab15931f7fad0c9acb8386904c/trunk/avr-size.patch
-  ++ lib.optional targetPlatform.isAvr ./avr-size.patch
-  ++ lib.optional stdenv.targetPlatform.isWindows ./windres-locate-gcc.patch
-  ;
+
+    # Adds AVR-specific options to "size" for compatibility with Atmel's downstream distribution
+    # Patch from arch-community
+    # https://github.com/archlinux/svntogit-community/blob/c8d53dd1734df7ab15931f7fad0c9acb8386904c/trunk/avr-size.patch
+    ./avr-size.patch
+
+    ./windres-locate-gcc.patch
+  ];
 
   outputs = [ "out" "info" "man" "dev" ]
   # Ideally we would like to always install 'lib' into a separate
