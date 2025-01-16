From: "apt-install-coffee" <jordan.mccallum@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform: fix cargoSetupHook for cross-compiling this patch changes cargoSetupHook to use targetPlatform instead of hostPlatform when checking for a target package's build dependencies. Since cargoSetupHook is a nativeBuildInput, when it compares platforms to check it it is running a cross compile it needs to use targetPlatform rather than hostPlatform else only host tooling will be used.
Date: Thu, 16 Jan 2025 04:39:17 +0000
Message-ID: <374220.patch.f4d45857c57a@nixpkgs.nixlore.dev>
In-Reply-To: <374220@nixpkgs.nixlore.dev>
References: <374220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374220/commits/f4d45857c57a2666607aaee31ca3435f3e795206
X-GitHub-Login: apt-install-coffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #355803
---
 pkgs/build-support/rust/hooks/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 37d1b6686255..78d2aa0a0244 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -67,11 +67,11 @@
         cargoConfig = ''
           [target."${stdenv.buildPlatform.rust.rustcTarget}"]
           "linker" = "${rust.envVars.ccForBuild}"
-          ${lib.optionalString (stdenv.buildPlatform.config != stdenv.hostPlatform.config) ''
-            [target."${stdenv.hostPlatform.rust.rustcTarget}"]
-            "linker" = "${rust.envVars.ccForHost}"
+          ${lib.optionalString (stdenv.hostPlatform.config != stdenv.targetPlatform.config) ''
+          [target."${stdenv.targetPlatform.rust.rustcTarget}"]
+          "linker" = "${rust.envVars.ccForTarget}"
           ''}
-          "rustflags" = [ "-C", "target-feature=${if stdenv.hostPlatform.isStatic then "+" else "-"}crt-static" ]
+          "rustflags" = [ "-C", "target-feature=${if stdenv.targetPlatform.isStatic then "+" else "-"}crt-static" ]
         '';
       };
     } ./cargo-setup-hook.sh) {};
