From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pidginPackages: re-add recurseIntoAttrs
Date: Fri, 26 Jul 2024 17:22:58 +0000
Message-ID: <330220.patch.52e5b77cf126@nixpkgs.nixlore.dev>
In-Reply-To: <330220@nixpkgs.nixlore.dev>
References: <330220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330220/commits/52e5b77cf12601635396edbf676d67402c8ee431
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was erroneously removed in 3abc5f7093e5849eccc7e1ab82a48861c4ac4489
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a64931c538f..fc0b778bee5a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33222,7 +33222,7 @@ with pkgs;
 
   picosnitch = callPackage ../tools/networking/picosnitch { };
 
-  pidginPackages = callPackage ../applications/networking/instant-messengers/pidgin/pidgin-plugins { };
+  pidginPackages = recurseIntoAttrs (callPackage ../applications/networking/instant-messengers/pidgin/pidgin-plugins { });
 
   inherit (pidginPackages) pidgin;
 
