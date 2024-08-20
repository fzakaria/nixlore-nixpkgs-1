From: "Kilian Mio" <86004375+Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] floorp: fix substitution of executable
Date: Tue, 20 Aug 2024 20:38:54 +0000
Message-ID: <336155.patch.40b84fb84aa0@nixpkgs.nixlore.dev>
In-Reply-To: <336155@nixpkgs.nixlore.dev>
References: <336155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336155/commits/40b84fb84aa0f1b5cd59a33be2ab7bf4a143c125
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing a regression introduced in commit e12df25

(cherry picked from commit 0b62c871caac864484a30b217959205dda69be72)
---
 pkgs/applications/networking/browsers/floorp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
index 6cc26ac589f7..2f1d035876cb 100644
--- a/pkgs/applications/networking/browsers/floorp/default.nix
+++ b/pkgs/applications/networking/browsers/floorp/default.nix
@@ -38,7 +38,7 @@
     # thus is the full /nix/store/[..] path. To avoid breaking PWAs with each
     # update, rely on `floorp` being in $PATH, as before.
     substituteInPlace floorp/browser/base/content/modules/ssb/LinuxSupport.mjs \
-      --replace-fail 'Services.dirsvc.get("XREExeF",Ci.nsIFile).path' floorp
+      --replace-fail 'Services.dirsvc.get("XREExeF",Ci.nsIFile).path' '"floorp"'
   '';
 
   updateScript = ./update.sh;
