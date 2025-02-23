From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] certbot-full: remove broken plugin
Date: Sun, 23 Feb 2025 03:37:59 +0000
Message-ID: <384420.patch.0d3dcf13a398@nixpkgs.nixlore.dev>
In-Reply-To: <384420@nixpkgs.nixlore.dev>
References: <384420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384420/commits/0d3dcf13a39834195ba52d3ac3c0f11cbf45147c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 282debc874be..bd1df376f72d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8552,7 +8552,7 @@ with pkgs;
   celt_0_5_1 = callPackage ../development/libraries/celt/0.5.1.nix { };
 
   certbot-full = certbot.withPlugins (cp: with cp; [
-    certbot-dns-cloudflare
+    # FIXME unbreak certbot-dns-cloudflare
     certbot-dns-google
     certbot-dns-ovh
     certbot-dns-rfc2136
