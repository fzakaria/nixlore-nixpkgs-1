From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gatekeeper: set version
Date: Thu, 10 Apr 2025 12:29:26 +0000
Message-ID: <397665.patch.ad9f29a0f177@nixpkgs.nixlore.dev>
In-Reply-To: <397665@nixpkgs.nixlore.dev>
References: <397665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397665/commits/ad9f29a0f177a5f092dd8aae92cb08ae666e1627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before:
 ➜ gator --version
gator version devel (unknown) (Feature State: beta), opa/v0.68.0, frameworks/v0.0.0-20241101234656-e78c8abd754a

 after:
 ➜ ./result/bin/gator --version
gator version 3.18.2 (Feature State: beta), opa/v0.68.0, frameworks/v0.0.0-20241101234656-e78c8abd754a
---
 pkgs/by-name/ga/gatekeeper/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ga/gatekeeper/package.nix b/pkgs/by-name/ga/gatekeeper/package.nix
index 15988ea3b421..beed470addd6 100644
--- a/pkgs/by-name/ga/gatekeeper/package.nix
+++ b/pkgs/by-name/ga/gatekeeper/package.nix
@@ -22,6 +22,10 @@ buildGoModule rec {
     installShellFiles
   ];
 
+  ldflags = [
+    "-X github.com/open-policy-agent/gatekeeper/v3/pkg/version.Version=${version}"
+  ];
+
   subPackages = [ "cmd/gator" ];
 
   postInstall = ''
