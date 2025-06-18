From: "Wulpey" <wulpine@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jjui: set version in ldflags
Date: Wed, 18 Jun 2025 08:28:35 +0000
Message-ID: <417773.patch.5c6891d0b148@nixpkgs.nixlore.dev>
In-Reply-To: <417773@nixpkgs.nixlore.dev>
References: <417773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417773/commits/5c6891d0b148e2f71c2484e53a1cb3d81203e5ed
X-GitHub-Login: wulpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jjui/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/jj/jjui/package.nix b/pkgs/by-name/jj/jjui/package.nix
index bf047485534d..b3e2b80a1315 100644
--- a/pkgs/by-name/jj/jjui/package.nix
+++ b/pkgs/by-name/jj/jjui/package.nix
@@ -17,6 +17,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-2nUU5rrVWBk+9ljC+OiAVLcRnWghPPfpvq5yoNSRdVk=";
 
+  ldflags = [ "-X main.Version=${finalAttrs.version}" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
