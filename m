From: "shivaraj-bh" <me@shivaraj-bh.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pyhanko: Unmark broken on darwin
Date: Mon, 11 Nov 2024 10:45:47 +0000
Message-ID: <355177.patch.c9a2725a061e@nixpkgs.nixlore.dev>
In-Reply-To: <355177@nixpkgs.nixlore.dev>
References: <355177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355177/commits/c9a2725a061e0ac7e9c1756d93d9c4aa8343e05f
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyhanko/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyhanko/default.nix b/pkgs/development/python-modules/pyhanko/default.nix
index cf46658aec26..30b7533e7de4 100644
--- a/pkgs/development/python-modules/pyhanko/default.nix
+++ b/pkgs/development/python-modules/pyhanko/default.nix
@@ -128,8 +128,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/MatthiasValvekens/pyHanko/blob/v${version}/docs/changelog.rst";
     license = lib.licenses.mit;
     maintainers = [ ];
-    # Most tests fail with:
-    # OSError: One or more parameters passed to a function were not valid.
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
