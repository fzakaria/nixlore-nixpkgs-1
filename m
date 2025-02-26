From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headscale: 0.25.0 -> 0.25.1, fix tests on darwin
Date: Wed, 26 Feb 2025 18:45:08 +0000
Message-ID: <385346.patch.b343f7a126f0@nixpkgs.nixlore.dev>
In-Reply-To: <385346@nixpkgs.nixlore.dev>
References: <385346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385346/commits/b343f7a126f0c197d4c18b7d51ad7c935273348e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/juanfont/headscale/compare/v0.25.0...v0.25.1
---
 pkgs/servers/headscale/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/headscale/default.nix b/pkgs/servers/headscale/default.nix
index 07c7c2b74099..a2efb35bc03e 100644
--- a/pkgs/servers/headscale/default.nix
+++ b/pkgs/servers/headscale/default.nix
@@ -3,18 +3,21 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  iana-etc,
+  libredirect,
   nixosTests,
   postgresql,
+  stdenv,
 }:
 buildGoModule rec {
   pname = "headscale";
-  version = "0.25.0";
+  version = "0.25.1";
 
   src = fetchFromGitHub {
     owner = "juanfont";
     repo = "headscale";
-    rev = "v${version}";
-    hash = "sha256-5CwaPaGh0yvHwmSpbsvc4ajkW9RbYVMilNTIJxeYcIs=";
+    tag = "v${version}";
+    hash = "sha256-CrdMxRAgrDE1lJ3v9AhCN+cKOVqmIVwjE0x+msSVT+c=";
   };
 
   vendorHash = "sha256-ZQj2A0GdLhHc7JLW7qgpGBveXXNWg9ueSG47OZQQXEw=";
@@ -29,10 +32,14 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  nativeCheckInputs = [ postgresql ];
+  nativeCheckInputs = [ libredirect.hook postgresql ];
 
   checkFlags = ["-short"];
 
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export NIX_REDIRECTS=/etc/protocols=${iana-etc}/etc/protocols:/etc/services=${iana-etc}/etc/services
+  '';
+
   postInstall = ''
     installShellCompletion --cmd headscale \
       --bash <($out/bin/headscale completion bash) \
