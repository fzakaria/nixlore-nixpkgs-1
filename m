From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix: mark i686-linux cross builds as broken
Date: Sun, 25 May 2025 23:07:20 +0000
Message-ID: <410945.patch.31395c766ea3@nixpkgs.nixlore.dev>
In-Reply-To: <410945@nixpkgs.nixlore.dev>
References: <410945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410945/commits/31395c766ea3ba4d31f6abb0e63b9d1a10b2ed18
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are broken on hydra's cross-trunk jobset since at least 2022-05-24
and more recently they've been getting stuck while running the
functional-tests and block a build slot until the hard timeout.

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 pkgs/tools/package-management/nix/common-meson.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/package-management/nix/common-meson.nix b/pkgs/tools/package-management/nix/common-meson.nix
index 8775feab540f..1e2bb73aef41 100644
--- a/pkgs/tools/package-management/nix/common-meson.nix
+++ b/pkgs/tools/package-management/nix/common-meson.nix
@@ -274,6 +274,10 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.lgpl21Plus;
     inherit maintainers teams;
     platforms = platforms.unix;
+    # Gets stuck in functional-tests in cross-trunk jobset and doesn't timeout
+    # https://hydra.nixos.org/build/298175022
+    # probably https://github.com/NixOS/nix/issues/13042
+    broken = stdenv.hostPlatform.system == "i686-linux" && stdenv.buildPlatform != stdenv.hostPlatform;
     outputsToInstall = [ "out" ] ++ optional enableDocumentation "man";
     mainProgram = "nix";
   };
