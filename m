From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uv-build: remove misleading `cargoBuildFlags`
Date: Fri, 16 May 2025 16:26:29 +0000
Message-ID: <407669.patch.ef74996502d2@nixpkgs.nixlore.dev>
In-Reply-To: <407669@nixpkgs.nixlore.dev>
References: <407669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407669/commits/ef74996502d2be661b00e50540ed23d34d0774ed
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.uv`'s `cargoBuildFlags` are currently `"--package" "uv"`, but there is no
need for this, as we only want the `uv-build` crate and module to build.
---
 pkgs/development/python-modules/uv-build/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/uv-build/default.nix b/pkgs/development/python-modules/uv-build/default.nix
index 9f327097992d..3179bc385cc8 100644
--- a/pkgs/development/python-modules/uv-build/default.nix
+++ b/pkgs/development/python-modules/uv-build/default.nix
@@ -14,7 +14,6 @@ buildPythonPackage {
     version
     src
     cargoDeps
-    cargoBuildFlags
     ;
 
   nativeBuildInputs = [
