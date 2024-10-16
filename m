From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/75] Revert "terraform-providers: bump go to 1.23"
Date: Wed, 16 Oct 2024 04:54:09 +0000
Message-ID: <348958.patch.4004da83e616@nixpkgs.nixlore.dev>
In-Reply-To: <348958@nixpkgs.nixlore.dev>
References: <348958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348958/commits/4004da83e616dd876c5ee17e636b7a59b1a71af5
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.23 is now the default

This reverts commit d67593d858e1f759246089cde74592773974578e.
---
 .../networking/cluster/terraform-providers/default.nix         | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index 2b34e7c6d544..9e4d3d824f7b 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , buildGoModule
-, buildGo123Module
 , fetchFromGitHub
 , fetchFromGitLab
 , callPackage
@@ -25,7 +24,7 @@ let
      , deleteVendor ? false
      , proxyVendor ? false
      , mkProviderFetcher ? fetchFromGitHub
-     , mkProviderGoModule ? buildGo123Module
+     , mkProviderGoModule ? buildGoModule
        # "https://registry.terraform.io/providers/vancluever/acme"
      , homepage ? ""
        # "registry.terraform.io/vancluever/acme"
