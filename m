From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: no longer filter out vendorSha256
Date: Thu, 28 Nov 2024 09:08:10 +0000
Message-ID: <359798.patch.7542b942a467@nixpkgs.nixlore.dev>
In-Reply-To: <359798@nixpkgs.nixlore.dev>
References: <359798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359798/commits/7542b942a4670f79e33a9d387ee253e37587582d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/module.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 993e18bd9fcc..d0766faeaaf6 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -59,7 +59,7 @@
 }@args':
 
 let
-  args = removeAttrs args' [ "overrideModAttrs" "vendorSha256" ];
+  args = removeAttrs args' [ "overrideModAttrs" ];
 
   GO111MODULE = "on";
   GOTOOLCHAIN = "local";
