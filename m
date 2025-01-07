From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glpi-agent: fix ip
Date: Tue, 07 Jan 2025 16:32:17 +0000
Message-ID: <371847.patch.dc835030f129@nixpkgs.nixlore.dev>
In-Reply-To: <371847@nixpkgs.nixlore.dev>
References: <371847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371847/commits/dc835030f129be4dda77fa96612bf0a74d10ef91
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9c4fe1b2b55af665f7577f702e2f933f7ffb6f1e)
---
 pkgs/by-name/gl/glpi-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glpi-agent/package.nix b/pkgs/by-name/gl/glpi-agent/package.nix
index a06ab0aef4e6..b38857429a3a 100644
--- a/pkgs/by-name/gl/glpi-agent/package.nix
+++ b/pkgs/by-name/gl/glpi-agent/package.nix
@@ -28,9 +28,9 @@ perlPackages.buildPerlPackage rec {
     patchShebangs bin
 
     substituteInPlace lib/GLPI/Agent/Tools/Linux.pm \
-      --replace-fail "/sbin/ip" $"{iproute2}/sbin/ip"
+      --replace-fail "/sbin/ip" "${lib.getExe' iproute2 "ip"}"
     substituteInPlace lib/GLPI/Agent/Task/Inventory/Linux/Networks.pm \
-      --replace-fail "/sbin/ip" "${iproute2}/sbin/ip"
+      --replace-fail "/sbin/ip" "${lib.getExe' iproute2 "ip"}"
   '';
 
   nativeBuildInputs = [ makeWrapper ];
