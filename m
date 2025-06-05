From: "Casey Link" <unnamedrambler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsocks: add nix-update-script ass updateScript
Date: Thu, 05 Jun 2025 08:42:10 +0000
Message-ID: <414171.patch.102cd8b146a1@nixpkgs.nixlore.dev>
In-Reply-To: <414171@nixpkgs.nixlore.dev>
References: <414171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414171/commits/102cd8b146a1bc808616e9694c5eb742195fb11d
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microsocks/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mi/microsocks/package.nix b/pkgs/by-name/mi/microsocks/package.nix
index 8cd33c602e02..1f935426dd4b 100644
--- a/pkgs/by-name/mi/microsocks/package.nix
+++ b/pkgs/by-name/mi/microsocks/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   fetchFromGitHub,
   lib,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,6 +24,8 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/rofl0r/microsocks/releases/tag/v${version}";
     description = "Tiny, portable SOCKS5 server with very moderate resource usage";
