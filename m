From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terramate: fix darwin
Date: Wed, 19 Mar 2025 03:13:56 +0000
Message-ID: <391159.patch.061e01c289d6@nixpkgs.nixlore.dev>
In-Reply-To: <391159@nixpkgs.nixlore.dev>
References: <391159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391159/commits/061e01c289d61bd847f1cc1828dd7160cdb662c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http: TLS handshake error from 127.0.0.1:53166: remote error: tls: bad
certificate
---
 pkgs/by-name/te/terramate/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/te/terramate/package.nix b/pkgs/by-name/te/terramate/package.nix
index 59b9478fb1f8..0d388b76ea8d 100644
--- a/pkgs/by-name/te/terramate/package.nix
+++ b/pkgs/by-name/te/terramate/package.nix
@@ -22,6 +22,9 @@ buildGoModule rec {
 
   ldflags = [ "-extldflags" "-static" ];
 
+  # Needed for the tests to pass on macOS
+  __darwinAllowLocalNetworking = true;
+
   # Disable failing E2E tests preventing the package from building
   excludedPackages = [ "./e2etests/cloud" "./e2etests/core" ];
 
