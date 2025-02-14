From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.moviepy: increase test timeout to 60s
Date: Fri, 14 Feb 2025 21:00:11 +0000
Message-ID: <382140.patch.3952142b9363@nixpkgs.nixlore.dev>
In-Reply-To: <382140@nixpkgs.nixlore.dev>
References: <382140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382140/commits/3952142b9363829730ee9dd51fb9186d75671139
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix https://github.com/NixOS/nixpkgs/issues/381908.
---
 pkgs/development/python-modules/moviepy/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/moviepy/default.nix b/pkgs/development/python-modules/moviepy/default.nix
index 81b45f7fdeff..16fb3111c608 100644
--- a/pkgs/development/python-modules/moviepy/default.nix
+++ b/pkgs/development/python-modules/moviepy/default.nix
@@ -71,7 +71,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
-  pytestFlagsArray = [ "--timeout=30" ];
+  # See https://github.com/NixOS/nixpkgs/issues/381908.
+  pytestFlagsArray = [ "--timeout=60" ];
 
   pythonImportsCheck = [ "moviepy" ];
 
