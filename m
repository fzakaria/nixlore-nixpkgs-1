From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "mailmanPackages: pin to Python 3.10"
Date: Mon, 30 Oct 2023 09:46:45 +0000
Message-ID: <264324.patch.2a3e8926d3fc@nixpkgs.nixlore.dev>
In-Reply-To: <264324@nixpkgs.nixlore.dev>
References: <264324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264324/commits/2a3e8926d3fca22ad57807f3f0032a63b6dfb2f7
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 516bafd406daec3fb8a801d0199bbb82cb237fd3.

Python was pinned because Django 3 didn't support Python 3.11, but now
we're on Django 4.
---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c53be487167..a02c261a26dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26590,9 +26590,7 @@ with pkgs;
 
   mackerel-agent = callPackage ../servers/monitoring/mackerel-agent { };
 
-  mailmanPackages = callPackage ../servers/mail/mailman {
-    python3 = python310;
-  };
+  mailmanPackages = callPackage ../servers/mail/mailman { };
   inherit (mailmanPackages) mailman mailman-hyperkitty;
   mailman-web = mailmanPackages.web;
 
