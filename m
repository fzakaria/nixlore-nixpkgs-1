From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reproxy: fix build on darwin
Date: Wed, 15 Jan 2025 15:07:38 +0000
Message-ID: <374080.patch.4391fb2ceed2@nixpkgs.nixlore.dev>
In-Reply-To: <374080@nixpkgs.nixlore.dev>
References: <374080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374080/commits/4391fb2ceed2fed78fcd20482c70127eebcc5bad
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reproxy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/reproxy/package.nix b/pkgs/by-name/re/reproxy/package.nix
index cae8a22373e8..18015a6acf2c 100644
--- a/pkgs/by-name/re/reproxy/package.nix
+++ b/pkgs/by-name/re/reproxy/package.nix
@@ -32,6 +32,8 @@ buildGoModule rec {
     mv $out/bin/{app,reproxy}
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "Simple edge server / reverse proxy";
     homepage = "https://reproxy.io/";
