From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgrok: 1.4.1 -> 1.4.4
Date: Thu, 23 Jan 2025 22:53:24 +0000
Message-ID: <376250.patch.aab72d10220c@nixpkgs.nixlore.dev>
In-Reply-To: <376250@nixpkgs.nixlore.dev>
References: <376250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376250/commits/aab72d10220c3d055a0aea91663b2f91df486670
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dc96e813ad53786b9ce3171dec73cd34a9a8c409)
---
 pkgs/by-name/pg/pgrok/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pg/pgrok/package.nix b/pkgs/by-name/pg/pgrok/package.nix
index 675d7a0bb50a..dd3c674b7416 100644
--- a/pkgs/by-name/pg/pgrok/package.nix
+++ b/pkgs/by-name/pg/pgrok/package.nix
@@ -9,12 +9,12 @@
 
 let
   pname = "pgrok";
-  version = "1.4.1";
+  version = "1.4.4";
   src = fetchFromGitHub {
     owner = "pgrok";
     repo = "pgrok";
-    rev = "v${version}";
-    hash = "sha256-P36rpFi5J+dF6FrVaPhqupG00h4kwr0qumt4ehL/7vU=";
+    tag = "v${version}";
+    hash = "sha256-1T3PUMgtEfjbCFmUKwKVofHPCCE0Hw1F18iC0mfh4KQ=";
   };
 in
 
@@ -31,12 +31,12 @@ buildGoModule {
     pnpm_9.configHook
   ];
 
-  pnpmDeps = pnpm_9.fetchDeps {
+  env.pnpmDeps = pnpm_9.fetchDeps {
     inherit pname version src;
     hash = "sha256-xObDEkNGMXcUqX9thAJoE45yzd7f15k2odDWv9X3RRE=";
   };
 
-  vendorHash = "sha256-X5FjzliIJdfJnNaUXBjv1uq5tyjMVjBbnLCBH/P0LFM=";
+  vendorHash = "sha256-1s8PPP/Q5bSJleCPZ6P4BwLEan/lelohRKX/0RStdvY=";
 
   ldflags = [
     "-s"
