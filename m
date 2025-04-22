From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: do not set the executable bit on desktop file
Date: Tue, 22 Apr 2025 09:44:47 +0000
Message-ID: <400781.patch.9de6d919a1f1@nixpkgs.nixlore.dev>
In-Reply-To: <400781@nixpkgs.nixlore.dev>
References: <400781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400781/commits/9de6d919a1f1f63ccccd5ebc630f11355febe82c
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevent Gnome to find the app correctly.
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 64cc87a62425..f2e7b430f825 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -487,7 +487,7 @@ let
               done
           fi
 
-          install -D -t $out/share/applications $desktopItem/share/applications/*
+          install -m 644 -D -t $out/share/applications $desktopItem/share/applications/*
 
         ''
         + lib.optionalString hasMozSystemDirPatch ''
