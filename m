From: "Ivan Kovalev" <ivan4kovalev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cloudflare-ddns: refactor buildGoModule usage
Date: Sun, 30 Mar 2025 16:46:43 +0000
Message-ID: <394668.patch.4b567a39f115@nixpkgs.nixlore.dev>
In-Reply-To: <394668@nixpkgs.nixlore.dev>
References: <394668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394668/commits/4b567a39f115b78620068229a67e4264a616e748
X-GitHub-Login: shokerplz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflare-ddns/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cl/cloudflare-ddns/package.nix b/pkgs/by-name/cl/cloudflare-ddns/package.nix
index 366936848246..477a10e4f221 100644
--- a/pkgs/by-name/cl/cloudflare-ddns/package.nix
+++ b/pkgs/by-name/cl/cloudflare-ddns/package.nix
@@ -3,14 +3,14 @@
   buildGoModule,
   fetchFromGitHub,
 }:
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "cloudflare-ddns";
   version = "1.15.1";
 
   src = fetchFromGitHub {
     owner = "favonia";
-    repo = pname;
-    rev = "v${version}";
+    repo = "cloudflare-ddns";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-/806eUsuWhiCnvO1DasPW2xVFYYxnmki3KIDre7gjrg=";
   };
 
@@ -32,4 +32,4 @@ buildGoModule rec {
     maintainers = with maintainers; [ ];
     platforms = platforms.unix ++ platforms.darwin;
   };
-}
+})
