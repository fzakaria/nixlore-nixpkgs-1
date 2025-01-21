From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pendulum: fix cross build
Date: Tue, 21 Jan 2025 15:37:47 +0000
Message-ID: <375566.patch.4d93d72f77ef@nixpkgs.nixlore.dev>
In-Reply-To: <375566@nixpkgs.nixlore.dev>
References: <375566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375566/commits/4d93d72f77efdd76950d0f01ff356b92e3b53467
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pendulum/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pendulum/default.nix b/pkgs/development/python-modules/pendulum/default.nix
index 718377eefd6f..e251eb9c4969 100644
--- a/pkgs/development/python-modules/pendulum/default.nix
+++ b/pkgs/development/python-modules/pendulum/default.nix
@@ -9,6 +9,7 @@
 
   # build-system
   poetry-core,
+  python,
   rustPlatform,
 
   # native dependencies
@@ -71,6 +72,8 @@ buildPythonPackage rec {
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ iconv ];
 
+  maturinBuildFlags = [ "--interpreter ${python.executable}" ];
+
   propagatedBuildInputs =
     [
       python-dateutil
