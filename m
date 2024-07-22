From: "e-renna" <ann3r@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nautilus-python: move from gnome scope to top-level
Date: Mon, 22 Jul 2024 17:54:57 +0000
Message-ID: <329209.patch.050c562dd5bb@nixpkgs.nixlore.dev>
In-Reply-To: <329209@nixpkgs.nixlore.dev>
References: <329209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329209/commits/050c562dd5bbf311e99d9d229b9d4f3fade395e6
X-GitHub-Login: 4nner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owncloud-client-nautilus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ow/owncloud-client-nautilus/package.nix b/pkgs/by-name/ow/owncloud-client-nautilus/package.nix
index 4689482cfe24..bf71d5af3ad5 100644
--- a/pkgs/by-name/ow/owncloud-client-nautilus/package.nix
+++ b/pkgs/by-name/ow/owncloud-client-nautilus/package.nix
@@ -1,4 +1,4 @@
-{ python3, fetchFromGitHub, gnome, stdenv, lib }:
+{ python3, fetchFromGitHub, nautilus-python, stdenv, lib }:
 stdenv.mkDerivation rec {
   pname = "owncloud-client-nautilus";
   version = "5.0.0";
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    gnome.nautilus-python
+    nautilus-python
     python3.pkgs.pygobject3
   ];
 
