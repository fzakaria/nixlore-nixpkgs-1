From: "Dan Sully" <dsully@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow nix-output-monitor to be optional
Date: Fri, 09 May 2025 16:54:04 +0000
Message-ID: <405650.patch.d81cccda92a0@nixpkgs.nixlore.dev>
In-Reply-To: <405650@nixpkgs.nixlore.dev>
References: <405650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405650/commits/d81cccda92a030064e1e3a4595fbc25e5a51fd78
X-GitHub-Login: dsully
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nh/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index 83a6d04ed5f9..50ea0da012ed 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -7,14 +7,14 @@
   fetchFromGitHub,
   nix-update-script,
   nvd,
-  nix-output-monitor,
+  # Make optional as nom is AGPL. This mirrors nix-community/nh/package.nix
+  use-nom ? true,
+  nix-output-monitor ? null,
   buildPackages,
 }:
+assert use-nom -> nix-output-monitor != null;
 let
-  runtimeDeps = [
-    nvd
-    nix-output-monitor
-  ];
+  runtimeDeps = [ nvd ] ++ lib.optionals use-nom [ nix-output-monitor ];
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nh";
