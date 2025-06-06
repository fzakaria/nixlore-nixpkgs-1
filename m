From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headscale: patch /machine/map endpoint vulnerability
Date: Fri, 06 Jun 2025 21:23:17 +0000
Message-ID: <414589.patch.6879530a886a@nixpkgs.nixlore.dev>
In-Reply-To: <414589@nixpkgs.nixlore.dev>
References: <414589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414589/commits/6879530a886ae6d0a85e310f9520dd2a3bc1c784
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/headscale/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/servers/headscale/default.nix b/pkgs/servers/headscale/default.nix
index 68edb88fb00c..8efa5cb67940 100644
--- a/pkgs/servers/headscale/default.nix
+++ b/pkgs/servers/headscale/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  fetchpatch,
   installShellFiles,
   iana-etc,
   libredirect,
@@ -20,6 +21,15 @@ buildGoModule rec {
     hash = "sha256-CrdMxRAgrDE1lJ3v9AhCN+cKOVqmIVwjE0x+msSVT+c=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-machine-map-endpoint-vulnerability.patch";
+      url = "https://github.com/juanfont/headscale/pull/2642.patch";
+      excludes = [ "CHANGELOG.md" ];
+      hash = "sha256-OmggrI0mkA3mk+k18oYWrQWt9iIFIbKE1cyB3ZBwbC4=";
+    })
+  ];
+
   vendorHash = "sha256-ZQj2A0GdLhHc7JLW7qgpGBveXXNWg9ueSG47OZQQXEw=";
 
   subPackages = [ "cmd/headscale" ];
