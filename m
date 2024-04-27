From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/31] tigerbeetle: move zig pin to top-level
Date: Sat, 27 Apr 2024 17:22:58 +0000
Message-ID: <307268.patch.ca40ec69603f@nixpkgs.nixlore.dev>
In-Reply-To: <307268@nixpkgs.nixlore.dev>
References: <307268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307268/commits/ca40ec69603f3a0fb550254a74e5c4601c267584
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tigerbeetle/package.nix | 4 ++--
 pkgs/top-level/all-packages.nix         | 4 ++++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tigerbeetle/package.nix b/pkgs/by-name/ti/tigerbeetle/package.nix
index 80bc95123362..b6c83f2923b9 100644
--- a/pkgs/by-name/ti/tigerbeetle/package.nix
+++ b/pkgs/by-name/ti/tigerbeetle/package.nix
@@ -1,14 +1,14 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, zig_0_11
+, zig
 , testers
 , tigerbeetle
 , nix-update-script
 }:
 let
   # Read [these comments](pkgs/development/compilers/zig/hook.nix#L12-L30) on the default Zig flags, and the associated links. tigerbeetle stopped exposing the `-Doptimize` build flag, so we can't use the default Nixpkgs zig hook as-is. tigerbeetle only exposes a boolean `-Drelease` flag which we'll add in the tigerbeetle derivation in this file.
-  custom_zig_hook = zig_0_11.hook.overrideAttrs (previousAttrs: {
+  custom_zig_hook = zig.hook.overrideAttrs (previousAttrs: {
     zig_default_flags = builtins.filter (flag: builtins.match "-Doptimize.*" flag == null) previousAttrs.zig_default_flags;
   });
 in
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ffc6bab5038..40d37a66e7a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14413,6 +14413,10 @@ with pkgs;
 
   tftp-hpa = callPackage ../tools/networking/tftp-hpa { };
 
+  tigerbeetle = callPackage ../by-name/ti/tigerbeetle/package.nix {
+    zig = zig_0_11;
+  };
+
   tigervnc = callPackage ../tools/admin/tigervnc { };
 
   tightvnc = callPackage ../tools/admin/tightvnc {
