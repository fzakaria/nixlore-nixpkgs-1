From: "uncenter" <47499684+uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lune: fix build on x86_64-darwin
Date: Tue, 21 Jan 2025 11:48:58 +0000
Message-ID: <375508.patch.878685f103d0@nixpkgs.nixlore.dev>
In-Reply-To: <375508@nixpkgs.nixlore.dev>
References: <375508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375508/commits/878685f103d02e15c1929758cb64e6e2fc0e7fde
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lune/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/lu/lune/package.nix b/pkgs/by-name/lu/lune/package.nix
index f7bdc03cf466..601d866fffb7 100644
--- a/pkgs/by-name/lu/lune/package.nix
+++ b/pkgs/by-name/lu/lune/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
@@ -54,7 +53,5 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/lune-org/lune/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mpl20;
     maintainers = with maintainers; [ lammermann ];
-    # note: Undefined symbols for architecture x86_64
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
