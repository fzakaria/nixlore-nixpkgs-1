From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.aubio:: remove buildInputs
Date: Sat, 11 Jan 2025 21:39:58 +0000
Message-ID: <373043.patch.e6ec408b5b6d@nixpkgs.nixlore.dev>
In-Reply-To: <373043@nixpkgs.nixlore.dev>
References: <373043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373043/commits/e6ec408b5b6da446c4bc0a1e5a5070b7b1be1f2c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aubio/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/python-modules/aubio/default.nix b/pkgs/development/python-modules/aubio/default.nix
index 16f7d663ee2f..05581d9f8b93 100644
--- a/pkgs/development/python-modules/aubio/default.nix
+++ b/pkgs/development/python-modules/aubio/default.nix
@@ -31,16 +31,6 @@ buildPythonPackage rec {
     })
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin (
-    with darwin.apple_sdk.frameworks;
-    [
-      Accelerate
-      AudioToolbox
-      CoreVideo
-      CoreGraphics
-    ]
-  );
-
   build-system = [ setuptools ];
 
   dependencies = [ numpy ];
