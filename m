From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] goeland: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:17:33 +0000
Message-ID: <600999.patch.16d84b984947@nixpkgs.nixlore.dev>
In-Reply-To: <600999@nixpkgs.nixlore.dev>
References: <600999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600999/commits/16d84b9849470cb7cb6ef28ea24873de914603bd
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goeland/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/goeland/package.nix b/pkgs/by-name/go/goeland/package.nix
index 3c275b7a793b..b054ae543955 100644
--- a/pkgs/by-name/go/goeland/package.nix
+++ b/pkgs/by-name/go/goeland/package.nix
@@ -26,6 +26,8 @@ buildGoModule (finalAttrs: {
 
   passthru.tests.nixos = nixosTests.goeland;
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Alternative to rss2email written in golang with many filters";
     mainProgram = "goeland";
