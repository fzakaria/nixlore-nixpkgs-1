From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.radios: fix darwin sandbox build
Date: Sat, 25 Nov 2023 23:33:38 +0000
Message-ID: <270009.patch.a9d204e786e7@nixpkgs.nixlore.dev>
In-Reply-To: <270009@nixpkgs.nixlore.dev>
References: <270009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270009/commits/a9d204e786e703a3f0f538b6aae7d0d89dab4860
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6b6e39e08d450645af644320b11fa15fcea3343e)
---
 pkgs/development/python-modules/radios/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/radios/default.nix b/pkgs/development/python-modules/radios/default.nix
index 608a21ca2be7..73630f59fd3a 100644
--- a/pkgs/development/python-modules/radios/default.nix
+++ b/pkgs/development/python-modules/radios/default.nix
@@ -62,6 +62,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "radios" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "Asynchronous Python client for the Radio Browser API";
     homepage = "https://github.com/frenck/python-radios";
