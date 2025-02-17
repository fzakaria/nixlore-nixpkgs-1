From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] cosmic-applibrary: hardcode repository name
Date: Mon, 17 Feb 2025 21:04:08 +0000
Message-ID: <382935.patch.9b1e9f90c854@nixpkgs.nixlore.dev>
In-Reply-To: <382935@nixpkgs.nixlore.dev>
References: <382935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382935/commits/9b1e9f90c85412dc880c0be96f55f63ed612d4a7
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes repo = pname anti-pattern
---
 pkgs/by-name/co/cosmic-applibrary/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-applibrary/package.nix b/pkgs/by-name/co/cosmic-applibrary/package.nix
index 0dd7624df4ed..df2029d47f83 100644
--- a/pkgs/by-name/co/cosmic-applibrary/package.nix
+++ b/pkgs/by-name/co/cosmic-applibrary/package.nix
@@ -9,13 +9,13 @@
   libxkbcommon,
   wayland,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "cosmic-applibrary";
   version = "0-unstable-2024-02-09";
 
   src = fetchFromGitHub {
     owner = "pop-os";
-    repo = pname;
+    repo = "cosmic-applibrary";
     rev = "e214e9867876c96b24568d8a45aaca2936269d9b";
     hash = "sha256-fZxDRktiHHmj7X3e5VyJJMO081auOpSMSsBnJdhhtR8=";
   };
