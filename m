From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codechecker: add `distutils` to `propagatedBuildInputs`
Date: Fri, 04 Apr 2025 08:54:08 +0000
Message-ID: <395967.patch.30c4b3714709@nixpkgs.nixlore.dev>
In-Reply-To: <395967@nixpkgs.nixlore.dev>
References: <395967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395967/commits/30c4b3714709ef88ea140434e8f7f5491891d484
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.12 removed the `distutils` module, which causes
errors when running CodeChecker sub-commands.
This patch adds `distutils` to ensure compatibility with Python 3.12.

Related: [Ericsson/codechecker#4350](https://github.com/Ericsson/codechecker/issues/4350)
---
 pkgs/by-name/co/codechecker/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
index f09011e8e68b..1c4317670a65 100644
--- a/pkgs/by-name/co/codechecker/package.nix
+++ b/pkgs/by-name/co/codechecker/package.nix
@@ -68,6 +68,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   propagatedBuildInputs = with python3Packages; [
+    distutils # required in python312 to call subcommands (see https://github.com/Ericsson/codechecker/issues/4350)
     lxml
     sqlalchemy
     alembic
