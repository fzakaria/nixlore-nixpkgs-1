From: "Funkeleinhorn" <git@funkeleinhorn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halloy: fix add halloy url scheme handler
Date: Sun, 27 Oct 2024 16:37:45 +0000
Message-ID: <351700.patch.0d2187f1b24c@nixpkgs.nixlore.dev>
In-Reply-To: <351700@nixpkgs.nixlore.dev>
References: <351700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351700/commits/0d2187f1b24c43c9515bba4756728735327133f0
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

halloy also registers the halloy:// scheme handler
and uses it for example to share themes. This commit adds
this scheme handler so halloy:// urls can be opened on NixOS.
---
 pkgs/by-name/ha/halloy/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index 2fc97ae6ad9d..37aad2e307c5 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -76,6 +76,7 @@ rustPlatform.buildRustPackage rec {
       mimeTypes = [
         "x-scheme-handler/irc"
         "x-scheme-handler/ircs"
+        "x-scheme-handler/halloy"
       ];
       categories = [
         "Network"
