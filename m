From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] tailscale-gitops-pusher: fix CGO_ENABLED inheritance
Date: Wed, 27 Nov 2024 18:26:37 +0000
Message-ID: <359641.patch.44defef51ca6@nixpkgs.nixlore.dev>
In-Reply-To: <359641@nixpkgs.nixlore.dev>
References: <359641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359641/commits/44defef51ca663e8753a84191ea768168ef09ff1
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscale-gitops-pusher/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix b/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix
index 5d76fe6f7a45..2585741a4814 100644
--- a/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix
+++ b/pkgs/by-name/ta/tailscale-gitops-pusher/package.nix
@@ -9,10 +9,13 @@ buildGo123Module {
     version
     src
     vendorHash
-    CGO_ENABLED
     ;
   pname = "tailscale-gitops-pusher";
 
+  env = {
+    inherit (tailscale) CGO_ENABLED;
+  };
+
   subPackages = [
     "cmd/gitops-pusher"
   ];
