From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.orjson: the maturin fix is no longer needed
Date: Mon, 16 Dec 2024 09:19:10 +0000
Message-ID: <365540.patch.daa4397bae9b@nixpkgs.nixlore.dev>
In-Reply-To: <365540@nixpkgs.nixlore.dev>
References: <365540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365540/commits/daa4397bae9bc59563411886e4337782ed037d4e
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/orjson/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
index 5476d86dab19..0086612c56b6 100644
--- a/pkgs/development/python-modules/orjson/default.nix
+++ b/pkgs/development/python-modules/orjson/default.nix
@@ -19,7 +19,6 @@
   python-dateutil,
   pytz,
   xxhash,
-  python,
 
   # for passthru.tests
   falcon,
@@ -49,8 +48,6 @@ buildPythonPackage rec {
     hash = "sha256-HlvsV3Bsxa4Ud1+RrEnDWKX82DRyfgBS7GvK9827/wE=";
   };
 
-  maturinBuildFlags = [ "--interpreter ${python.executable}" ];
-
   nativeBuildInputs =
     [ cffi ]
     ++ (with rustPlatform; [
