From: "Julian Stecklina" <js@alien8.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] jami: use systemdLibs instead of systemdMinimal
Date: Sun, 29 Oct 2023 12:15:21 +0000
Message-ID: <264163.patch.52a4c7ab50a0@nixpkgs.nixlore.dev>
In-Reply-To: <264163@nixpkgs.nixlore.dev>
References: <264163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264163/commits/52a4c7ab50a0f7f3b4b51464a7606d436d25caa8
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec43693eebe9..c464107b9603 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41929,8 +41929,6 @@ with pkgs;
 
   jami = qt6Packages.callPackage ../applications/networking/instant-messengers/jami {
     fmt = fmt_9;
-    # TODO: remove once `udev` is `systemdMinimal` everywhere.
-    udev = systemdMinimal;
     jack = libjack2;
   };
 
