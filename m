From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] python311Packages.nitime: fix pyproject.toml substitution
Date: Mon, 15 Jul 2024 18:08:37 +0000
Message-ID: <327444.patch.4f37fc7a4871@nixpkgs.nixlore.dev>
In-Reply-To: <327444@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444/commits/4f37fc7a48712cea23ea3cd8d7b5bc0cbaaaa22e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nitime/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nitime/default.nix b/pkgs/development/python-modules/nitime/default.nix
index e9a1ac4c3a18..6cc35b662c00 100644
--- a/pkgs/development/python-modules/nitime/default.nix
+++ b/pkgs/development/python-modules/nitime/default.nix
@@ -27,11 +27,11 @@ buildPythonPackage rec {
     hash = "sha256-4Ie8fuk9CKdn/64TsCfN2No2dU16ICpBRWYerqqF0/0=";
   };
 
-  # Upstream wants to build against the oldest version of numpy possible, but
-  # we only want to build against the most recent version.
+  # Upstream wants to build against the newest version of numpy possible, but
+  # we only want to build against our default numpy.
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace "numpy==" "numpy>="
+      --replace-fail "numpy>=2.0.0rc1,<3" "numpy"
   '';
 
   nativeBuildInputs = [
