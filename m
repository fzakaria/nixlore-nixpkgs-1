From: =?utf-8?q?Jean-Fran=C3=A7ois_Roche?= <jfroche@pyxel.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.mdformat-gfm: fix build
Date: Mon, 22 Jan 2024 22:01:14 +0000
Message-ID: <283013.patch.8c3854a71f7a@nixpkgs.nixlore.dev>
In-Reply-To: <283013@nixpkgs.nixlore.dev>
References: <283013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283013/commits/8c3854a71f7a2007d049f5f26be0c5d4a76624bf
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the latest update of `mdit-py-plugins` [to
0.4.0](https://github.com/marsam/nixpkgs/commit/6a4cbb9ba7e161ac37947f753f21364db025cf56), this package is
broken. The error is related to `mdformat-gfm` 0.3.5 which have the
following constraint: `mdit-py-plugins<0.4.0,>=0.2.0`.

This constraint has been relaxed
[here](https://github.com/hukkin/mdformat-gfm/commit/e60f449674d8f8dc91f9e348dd1c08d1ddc244ff)
but it hasn't been released yet. This commit uses the latest commit of
the mdformat-gfm project to fix the build.
---
 pkgs/development/python-modules/mdformat-gfm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mdformat-gfm/default.nix b/pkgs/development/python-modules/mdformat-gfm/default.nix
index de5a1d2ac68b..6edce497a726 100644
--- a/pkgs/development/python-modules/mdformat-gfm/default.nix
+++ b/pkgs/development/python-modules/mdformat-gfm/default.nix
@@ -21,8 +21,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "hukkin";
     repo = pname;
-    rev = "refs/tags/${version}";
-    hash = "sha256-7sIa50jCN+M36Y0C05QaAL+TVwLzKxJ0gzpZI1YQFxg=";
+    rev = "735781e3fcf95d92cd4537a9712893d00415cd63";
+    hash = "sha256-dQsYL2I3bWmdgoxIHhW6e+Sz8kfjD1bR5XZmpmUYCV8=";
   };
 
   nativeBuildInputs = [
