From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devenv: fix build on darwin
Date: Wed, 11 Sep 2024 07:39:32 +0000
Message-ID: <341157.patch.efd9b31d0968@nixpkgs.nixlore.dev>
In-Reply-To: <341157@nixpkgs.nixlore.dev>
References: <341157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341157/commits/efd9b31d09687e6e09ffa41c58524e9698d20a5e
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devenv/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index 5b0e64169e91..29c8333e4117 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -4,19 +4,17 @@
 , makeWrapper
 , rustPlatform
 , testers
-
 , cachix
 , darwin
 , libgit2
-, nix
+, nixVersions
 , openssl
 , pkg-config
-
 , devenv  # required to run version test
 }:
 
 let
-  devenv_nix = nix.overrideAttrs (old: {
+  devenv_nix = nixVersions.nix_2_24.overrideAttrs (old: {
     version = "2.24-devenv";
     src = fetchFromGitHub {
       owner = "domenkozar";
