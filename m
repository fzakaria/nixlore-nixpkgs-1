From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reflex: unbreak
Date: Sun, 23 Mar 2025 23:32:22 +0000
Message-ID: <392551.patch.c789f4fff4fe@nixpkgs.nixlore.dev>
In-Reply-To: <392551@nixpkgs.nixlore.dev>
References: <392551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392551/commits/c789f4fff4fe8a6d81e13a0cb5ad57fdf67c8448
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happened due to the psutil bump to 7.0.0, [only breakage](https://github.com/giampaolo/psutil/blob/master/HISTORY.rst#700) is removal of `memory_info_ex` which reflex does not use.

fixes https://hydra.nixos.org/build/293071057
---
 pkgs/development/python-modules/reflex/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index a99f1968f775..5ecdfec51993 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -62,6 +62,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "fastapi"
     "gunicorn"
+    "psutil" # not affected by removed deprecated method
   ];
 
   pythonRemoveDeps = [
