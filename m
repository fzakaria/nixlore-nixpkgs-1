From: =?utf-8?b?QWzDoW4gRi4gTXXDsW96?= <afer.mg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazarr: fix unpackPhase error
Date: Thu, 06 Jun 2024 15:52:03 +0000
Message-ID: <317780.patch.5384c5a05f36@nixpkgs.nixlore.dev>
In-Reply-To: <317780@nixpkgs.nixlore.dev>
References: <317780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317780/commits/5384c5a05f36dd5e3bbb6fbdd29ac3576e1eb294
X-GitHub-Login: afermg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resubmitting https://github.com/NixOS/nixpkgs/pull/316551/commits/aed55c862eed74c90c347dfdae995378a8357da4 on master with title fixed.
---
 pkgs/servers/bazarr/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/bazarr/default.nix b/pkgs/servers/bazarr/default.nix
index 04c5954e1863..662340a74763 100644
--- a/pkgs/servers/bazarr/default.nix
+++ b/pkgs/servers/bazarr/default.nix
@@ -17,6 +17,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-1OqbCyQmA33ZvyCE11ZSyVwEgyym0Y0EX6qx3g71lnQ=";
   };
 
+  unpackPhase = ''
+   unzip -o $src
+  '';
+
   nativeBuildInputs = [ unzip makeWrapper ];
 
   buildInputs = [
