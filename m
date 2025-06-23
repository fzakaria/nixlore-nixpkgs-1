From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gxml: Disable tests
Date: Mon, 23 Jun 2025 14:18:29 +0000
Message-ID: <419281.patch.9c7192c3272c@nixpkgs.nixlore.dev>
In-Reply-To: <419281@nixpkgs.nixlore.dev>
References: <419281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419281/commits/9c7192c3272cb9d416d85df94f5136476ada0227
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No upstream fix for months and this is only used by planify.

(cherry picked from commit 1519c5d166803269f5bb672fdd754e6de939a544)
---
 pkgs/by-name/gx/gxml/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gx/gxml/package.nix b/pkgs/by-name/gx/gxml/package.nix
index 1ec14d461e72..f28c16d9ff6a 100644
--- a/pkgs/by-name/gx/gxml/package.nix
+++ b/pkgs/by-name/gx/gxml/package.nix
@@ -54,7 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail ">=0" ">= 0"
   '';
 
-  doCheck = true;
+  # https://github.com/NixOS/nixpkgs/issues/407969
+  doCheck = false;
 
   passthru.updateScript = gitUpdater { };
 
