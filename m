From: "Nikolaj Hey Hinnerskov" <nhin@912134.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] optax: don't propagate jaxlib to avoid collisions
Date: Sat, 10 Feb 2024 14:44:07 +0000
Message-ID: <287793.patch.cf6be3c6e222@nixpkgs.nixlore.dev>
In-Reply-To: <287793@nixpkgs.nixlore.dev>
References: <287793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287793/commits/cf6be3c6e2227a7e870e52d000f02ac59673533c
X-GitHub-Login: nhey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move jaxlib into `nativeBuildInputs` to prevent collisions on jaxlib
with other packages.
---
 pkgs/development/python-modules/optax/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/optax/default.nix b/pkgs/development/python-modules/optax/default.nix
index b693afc4771c..80b36993c294 100644
--- a/pkgs/development/python-modules/optax/default.nix
+++ b/pkgs/development/python-modules/optax/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     "testsout"
   ];
 
-  buildInputs = [
+  nativeBuildInputs = [
     jaxlib
   ];
 
