From: "Dan Sully" <dsully@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nh: allow nix-output-monitor to be optional
Date: Fri, 09 May 2025 16:51:27 +0000
Message-ID: <405648.patch.13de0db6b8c2@nixpkgs.nixlore.dev>
In-Reply-To: <405648@nixpkgs.nixlore.dev>
References: <405648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405648/commits/13de0db6b8c27afadd80d2c5bb118d844fb4be0c
X-GitHub-Login: dsully
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nh/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index 83a6d04ed5f9..92652d66f26e 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -7,14 +7,13 @@
   fetchFromGitHub,
   nix-update-script,
   nvd,
+  # Make optional as nom is AGPL. This mirrors nix-community/nh/package.nix
+  use-nom ? true,
   nix-output-monitor,
   buildPackages,
 }:
 let
-  runtimeDeps = [
-    nvd
-    nix-output-monitor
-  ];
+  runtimeDeps = [ nvd ] ++ lib.optionals use-nom [ nix-output-monitor ];
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nh";
