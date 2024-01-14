From: "mdarocha" <git@mdarocha.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] j4-dmenu-desktop: pin to gcc12 It doesn't compile with gcc13
Date: Sun, 14 Jan 2024 12:05:31 +0000
Message-ID: <280925.patch.1aa139f6d113@nixpkgs.nixlore.dev>
In-Reply-To: <280925@nixpkgs.nixlore.dev>
References: <280925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280925/commits/1aa139f6d1133e2b541ce34aec3717ab5487758c
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d416e506d603..f30e9c45af35 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32860,7 +32860,7 @@ with pkgs;
 
   bip = callPackage ../applications/networking/irc/bip { };
 
-  j4-dmenu-desktop = callPackage ../applications/misc/j4-dmenu-desktop { };
+  j4-dmenu-desktop = pin-to-gcc12-if-gcc13 (callPackage ../applications/misc/j4-dmenu-desktop { });
 
   jabcode = callPackage ../development/libraries/jabcode { };
 
