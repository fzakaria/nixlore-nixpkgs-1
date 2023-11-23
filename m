From: "Janik H." <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alice-lg: add passthru.tests
Date: Thu, 23 Nov 2023 08:07:38 +0000
Message-ID: <269395.patch.1468c6749109@nixpkgs.nixlore.dev>
In-Reply-To: <269395@nixpkgs.nixlore.dev>
References: <269395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269395/commits/1468c67491091ac5a98611a5e7194ce6d9637278
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/alice-lg/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/alice-lg/default.nix b/pkgs/servers/alice-lg/default.nix
index d60404016ca9..c81ca8f5c121 100644
--- a/pkgs/servers/alice-lg/default.nix
+++ b/pkgs/servers/alice-lg/default.nix
@@ -5,6 +5,7 @@
 , stdenv
 , yarn
 , nodejs
+, nixosTests
 , git
 , prefetch-yarn-deps
 }:
@@ -74,6 +75,8 @@ buildGoModule rec {
   subPackages = [ "cmd/alice-lg" ];
   doCheck = false;
 
+  passthru.tests = nixosTests.alice-lg;
+
   meta = with lib; {
     homepage = "https://github.com/alice-lg/alice-lg";
     description = "A looking-glass for BGP sessions";
