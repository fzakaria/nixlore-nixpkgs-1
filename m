From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nufmt: unstable-2023-09-25 -> 0-unstable-2024-10-15
Date: Mon, 14 Oct 2024 21:22:38 +0000
Message-ID: <348627.patch.b9aac85c3afa@nixpkgs.nixlore.dev>
In-Reply-To: <348627@nixpkgs.nixlore.dev>
References: <348627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348627/commits/b9aac85c3afaa83ddd71d013474f9f0c3a04e928
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nufmt/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nu/nufmt/package.nix b/pkgs/by-name/nu/nufmt/package.nix
index d5d0424558f1..4d398f3478a1 100644
--- a/pkgs/by-name/nu/nufmt/package.nix
+++ b/pkgs/by-name/nu/nufmt/package.nix
@@ -4,18 +4,19 @@
   fetchFromGitHub,
   rustPlatform,
   darwin,
+  llvmPackages,
   nix-update-script,
   ...
 }:
 rustPlatform.buildRustPackage rec {
   pname = "nufmt";
-  version = "unstable-2023-09-25";
+  version = "0-unstable-2024-10-15";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nufmt";
-    rev = "796ee834c1e31ead4c5479bf2827a4339c5d61d1";
-    hash = "sha256-BwKLl8eMCrqVt9PA5SHAXxu3ypP2ePcSuljKL+wSkvw=";
+    rev = "37b473be178fd752b5bf421f8b20f48209e9c2ec";
+    hash = "sha256-BrVWw6oklG70UomKDv5IBvoFIjtpajHKV37fh4fnK3E=";
   };
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin (
@@ -25,7 +26,10 @@ rustPlatform.buildRustPackage rec {
     ]
   );
 
-  cargoHash = "sha256-16Z20opeZpoa7h258um+grL3ktPmY4P0M/tqMTr5hYc=";
+  env.LIBCLANG_PATH = lib.optionalString stdenv.cc.isClang "${llvmPackages.libclang.lib}/lib";
+
+  cargoHash = "sha256-eKQJanQ9ax5thc2DuO0yIgovor+i5Soylw58I2Y5cHw=";
+
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
