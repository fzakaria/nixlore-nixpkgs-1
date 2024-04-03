From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _64gram: fix uppercase letter in pname
Date: Wed, 03 Apr 2024 15:53:07 +0000
Message-ID: <301275.patch.1484678e2fff@nixpkgs.nixlore.dev>
In-Reply-To: <301275@nixpkgs.nixlore.dev>
References: <301275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301275/commits/1484678e2fffc3abc1689eeacffefca2cbc9a51a
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pname should not contain uppercase letters, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
---
 pkgs/by-name/_6/_64gram/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index 28ea269965bd..235281f269b0 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -5,8 +5,7 @@
 }:
 
 telegram-desktop.overrideAttrs (old: rec {
-
-  pname = "64Gram";
+  pname = "64gram";
   version = "1.1.15";
 
   src = fetchFromGitHub {
