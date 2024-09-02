From: "jokatzke" <jokatzke@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fastapi: fix name clash with fastapi-cli
Date: Mon, 02 Sep 2024 07:13:54 +0000
Message-ID: <338952.patch.57c9293942d1@nixpkgs.nixlore.dev>
In-Reply-To: <338952@nixpkgs.nixlore.dev>
References: <338952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338952/commits/57c9293942d101ca9d3ef81ffdd48d8b05a0e532
X-GitHub-Login: jokatzke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastapi/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index 81e51b02150f..f57f560030bb 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -51,6 +51,15 @@ buildPythonPackage rec {
     hash = "sha256-M09yte0BGC5w3AZSwDUr9qKUrotqVklO8mwyms9B95Y=";
   };
 
+  # the fastapi script is already provided by fastapi-cli; the one provided by fastapi itself is
+  # simply a wrapper that provides an error message when fastapi-cli is not installed.
+  # including this script results in a name clash when trying to use fastapi in any python
+  # environment.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'fastapi = "fastapi.cli:main"' ""
+  '';
+
   build-system = [ pdm-backend ];
 
   pythonRelaxDeps = [
