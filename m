From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.orjson: the maturin fix is no longer needed
Date: Sun, 30 Mar 2025 23:28:59 +0000
Message-ID: <394748.patch.b567a1ace72c@nixpkgs.nixlore.dev>
In-Reply-To: <394748@nixpkgs.nixlore.dev>
References: <394748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394748/commits/b567a1ace72c106c3c2e688fe49911ad6466f7cf
X-GitHub-Login: notalltim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/orjson/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
index 8f8d9dffc065..f2fc1d3a5640 100644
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
     hash = "sha256-MACmdptHmnifBTfB5s+CY6npAOFIrh0zvrIImYghGsw=";
   };
 
-  maturinBuildFlags = [ "--interpreter ${python.executable}" ];
-
   nativeBuildInputs =
     [ cffi ]
     ++ (with rustPlatform; [
