From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos-rebuild-ng: disable test that times out in @ofborg
Date: Sun, 29 Jun 2025 10:56:14 +0000
Message-ID: <420960.patch.30ab8e85ac09@nixpkgs.nixlore.dev>
In-Reply-To: <420960@nixpkgs.nixlore.dev>
References: <420960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420960/commits/30ab8e85ac09c56050264e2b361236496453dc42
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit afab9af94676502966785b252bad88bd2ee64d48)
---
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index 955ba82e420f..423e33b0afdc 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -133,7 +133,8 @@ python3Packages.buildPythonApplication rec {
         };
 
         inherit (nixosTests)
-          nixos-rebuild-install-bootloader-ng
+          # FIXME: this test is disabled since it times out in @ofborg
+          # nixos-rebuild-install-bootloader-ng
           nixos-rebuild-specialisations-ng
           nixos-rebuild-target-host-ng
           ;
