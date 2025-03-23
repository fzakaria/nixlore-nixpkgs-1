From: "Matic Rupnik" <m@r.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] final
Date: Sun, 23 Mar 2025 17:59:52 +0000
Message-ID: <392467.patch.3882ed1a9463@nixpkgs.nixlore.dev>
In-Reply-To: <392467@nixpkgs.nixlore.dev>
References: <392467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392467/commits/3882ed1a946357a52990dbf67bdf26ae0c446f0d
X-GitHub-Login: mrupnikm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/helm-sops/default.nix       | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/helm-sops/default.nix b/pkgs/applications/networking/cluster/helm-sops/default.nix
index f5d2381c2619..f8e502ee3952 100644
--- a/pkgs/applications/networking/cluster/helm-sops/default.nix
+++ b/pkgs/applications/networking/cluster/helm-sops/default.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, buildGoModule, fetchFromGitHub, helm, sops }:
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  helm,
+  sops,
+}:
 
 buildGoModule rec {
   pname = "helm-sops";
@@ -12,7 +19,10 @@ buildGoModule rec {
 
   vendorHash = "sha256-jynNpi9XRaLLW1rbvFTgX5CHDoJxagFpx9nGK0F2H0Y=";
 
-  nativeBuildInputs = [ helm sops ];
+  nativeBuildInputs = [
+    helm
+    sops
+  ];
 
   meta = with lib; {
     description = "A Helm plugin to encrypt secrets with SOPS";
