From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stravaweblib: use nix-update-script
Date: Sat, 23 Nov 2024 17:08:22 +0000
Message-ID: <358503.patch.23f674f53d20@nixpkgs.nixlore.dev>
In-Reply-To: <358503@nixpkgs.nixlore.dev>
References: <358503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358503/commits/23f674f53d2042733731a9759ce3bf0c59f327c2
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stravaweblib/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/stravaweblib/default.nix b/pkgs/development/python-modules/stravaweblib/default.nix
index 210b62755add..b1bae6f28b01 100644
--- a/pkgs/development/python-modules/stravaweblib/default.nix
+++ b/pkgs/development/python-modules/stravaweblib/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  nix-update-script,
 
   # setuptools
   setuptools,
@@ -35,6 +36,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "stravaweblib" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Python library for extending the Strava v3 API using web scraping";
     homepage = "https://github.com/pR0Ps/stravaweblib";
