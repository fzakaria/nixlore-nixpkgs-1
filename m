From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mediawiki: don't assume language of main page
Date: Sun, 26 Nov 2023 19:00:04 +0000
Message-ID: <270230.patch.866d0c9885df@nixpkgs.nixlore.dev>
In-Reply-To: <270230@nixpkgs.nixlore.dev>
References: <270230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270230/commits/866d0c9885dfdc585d8fb7456d4cbd658ea2bdc3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mainpage might be named Hauptseite and mediawiki redirects from
/wiki/ on its own to there

(cherry picked from commit 28cd85ad8fd891bd3a1fe1a02979b7464659258a)
---
 nixos/modules/services/web-apps/mediawiki.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
index a11660a041de..52592ae2e6c4 100644
--- a/nixos/modules/services/web-apps/mediawiki.nix
+++ b/nixos/modules/services/web-apps/mediawiki.nix
@@ -575,7 +575,7 @@ in
 
           # Explicit access to the root website, redirect to main page (adapt as needed)
           "= /".extraConfig = ''
-            return 301 /wiki/Main_Page;
+            return 301 /wiki/;
           '';
 
           # Every other entry point will be disallowed.
