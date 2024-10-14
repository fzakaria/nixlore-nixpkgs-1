From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nufmt: add update script
Date: Mon, 14 Oct 2024 21:22:37 +0000
Message-ID: <348627.patch.cb5cfd9a6f3d@nixpkgs.nixlore.dev>
In-Reply-To: <348627@nixpkgs.nixlore.dev>
References: <348627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348627/commits/cb5cfd9a6f3d7bea462ad40813b1af414036ac58
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nufmt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nu/nufmt/package.nix b/pkgs/by-name/nu/nufmt/package.nix
index fa6f212b94d1..d5d0424558f1 100644
--- a/pkgs/by-name/nu/nufmt/package.nix
+++ b/pkgs/by-name/nu/nufmt/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   rustPlatform,
   darwin,
+  nix-update-script,
   ...
 }:
 rustPlatform.buildRustPackage rec {
@@ -25,6 +26,7 @@ rustPlatform.buildRustPackage rec {
   );
 
   cargoHash = "sha256-16Z20opeZpoa7h258um+grL3ktPmY4P0M/tqMTr5hYc=";
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
     description = "Nushell formatter";
