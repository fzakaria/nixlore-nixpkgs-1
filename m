From: "Tucker Shea" <tucker@tuckershea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: include get-authkey binary
Date: Sat, 10 May 2025 16:44:44 +0000
Message-ID: <405940.patch.a3ed850aa03a@nixpkgs.nixlore.dev>
In-Reply-To: <405940@nixpkgs.nixlore.dev>
References: <405940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405940/commits/a3ed850aa03a45acfdf1058263bc9cd0c87dc08e
X-GitHub-Login: NoRePercussions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tailscale ships a get-authkey utility for automatically generating
authkeys for machine authentication from long-lived OAuth2 secrets.

Since it is so coupled to Tailscale, it makes sense to include it
in the tailscale package versus splitting it into its own package.
---
 pkgs/by-name/ta/tailscale/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 03265b7bf6fc..d4f318788ccb 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -58,6 +58,7 @@ buildGoModule {
   subPackages = [
     "cmd/derper"
     "cmd/derpprobe"
+    "cmd/get-authkey"
     "cmd/tailscaled"
     "cmd/tsidp"
   ];
