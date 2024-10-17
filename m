From: "Will Harris" <30779570+fjij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotestsum: 1.11.0 -> 1.12.0
Date: Thu, 17 Oct 2024 21:02:26 +0000
Message-ID: <349366.patch.c972c7eabfa6@nixpkgs.nixlore.dev>
In-Reply-To: <349366@nixpkgs.nixlore.dev>
References: <349366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349366/commits/c972c7eabfa6d0a8af3b5c91f3b52da37b40ef5d
X-GitHub-Login: fjij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotestsum/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/gotestsum/package.nix b/pkgs/by-name/go/gotestsum/package.nix
index 810fe5438fe8..4e22f84ecd1f 100644
--- a/pkgs/by-name/go/gotestsum/package.nix
+++ b/pkgs/by-name/go/gotestsum/package.nix
@@ -8,18 +8,17 @@ let
 in
 buildGoModule {
   pname = "gotestsum";
-
-  # move back to stable releases when build is successful
-  version = "${version}-unstable-2024-09-17";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "gotestyourself";
     repo = "gotestsum";
-    rev = "2f61a73f997821b2e5a1823496e8362630e213f9";
-    hash = "sha256-5zgchATcpoM4g5Mxex9wYanzrR0Pie9GYqx48toORkM=";
+    rev = "v${version}";
+    hash = "sha256-eve3G5JhvaUapAenoIDn2ClHqljpviVpmJl4ZaAUqTs=";
   };
 
-  vendorHash = "sha256-DR4AyEhgD71hFFEAnPfSxaWYFFV7FlPugZBHUjDynEE=";
+  vendorHash = "sha256-JT9x1xuWKTiMQ8jxZuW+ZwRRQt2Y4Lk8peESvgTgimc=";
+  proxyVendor = true;
 
   doCheck = false;
 
