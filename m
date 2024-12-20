From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] renode-unstable: Fix invalid string escape
Date: Fri, 20 Dec 2024 19:55:32 +0000
Message-ID: <366919.patch.09f708dccc78@nixpkgs.nixlore.dev>
In-Reply-To: <366919@nixpkgs.nixlore.dev>
References: <366919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366919/commits/09f708dccc78aee336f000e869cdd40c7db75bbf
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 69f9bc37c77029490c81c8813da8c343ed917a9f)
---
 pkgs/by-name/re/renode-unstable/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
index 071188f7be21..f9e1b4259040 100644
--- a/pkgs/by-name/re/renode-unstable/package.nix
+++ b/pkgs/by-name/re/renode-unstable/package.nix
@@ -16,7 +16,7 @@ renode.overrideAttrs (
 
     passthru.updateScript =
       let
-        versionRegex = "[0-9\.\+]+[^\+]*.";
+        versionRegex = "[0-9\\.\\+]+[^\\+]*.";
       in
       writeScript "${finalAttrs.pname}-updater" ''
         #!/usr/bin/env nix-shell
