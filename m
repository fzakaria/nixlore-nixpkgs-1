From: "netali" <me@netali.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datasette: fix build
Date: Sat, 21 Oct 2023 22:00:29 +0000
Message-ID: <262618.patch.f07cf0210a21@nixpkgs.nixlore.dev>
In-Reply-To: <262618@nixpkgs.nixlore.dev>
References: <262618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262618/commits/f07cf0210a215ef498a80272130f5e8701c561f5
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build of the package datasette was broken due a missing quote after
substituteInPlace. This commit fixes this.
---
 pkgs/development/python-modules/datasette/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datasette/default.nix b/pkgs/development/python-modules/datasette/default.nix
index 55c9cd652aa8..e5d169b6d3cc 100644
--- a/pkgs/development/python-modules/datasette/default.nix
+++ b/pkgs/development/python-modules/datasette/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace '"pytest-runner"' "
+      --replace '"pytest-runner"' ""
   '';
 
   propagatedBuildInputs = [
