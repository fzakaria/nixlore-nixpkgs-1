From: "Sergey Vlasov" <sigprof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] i3: make postPatch work for older forks too
Date: Sun, 10 Mar 2024 20:17:22 +0000
Message-ID: <294809.patch.a32ddd6d6cd4@nixpkgs.nixlore.dev>
In-Reply-To: <294809@nixpkgs.nixlore.dev>
References: <294809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294809/commits/a32ddd6d6cd46b2af58632d0f2280998c88f28c6
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `i3-rounded` package is derived from `i3`, but uses some old fork of
`i3` which does not have the `318-i3-dmenu-desktop.t` testcase.  Make
the code in `postPatch` check whether that testcase is actually present,
so that the build of `i3-rounded` does not fail.
---
 pkgs/applications/window-managers/i3/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
index d1e304942557..76c6dc845e2d 100644
--- a/pkgs/applications/window-managers/i3/default.nix
+++ b/pkgs/applications/window-managers/i3/default.nix
@@ -39,8 +39,10 @@ stdenv.mkDerivation rec {
 
     # This testcase generates a Perl executable file with a shebang, and
     # patchShebangs can't replace a shebang in the middle of a file.
-    substituteInPlace testcases/t/318-i3-dmenu-desktop.t \
-      --replace-fail "#!/usr/bin/env perl" "#!${perl}/bin/perl"
+    if [ -f testcases/t/318-i3-dmenu-desktop.t ]; then
+      substituteInPlace testcases/t/318-i3-dmenu-desktop.t \
+        --replace-fail "#!/usr/bin/env perl" "#!${perl}/bin/perl"
+    fi
   '';
 
   doCheck = stdenv.hostPlatform.system == "x86_64-linux";
