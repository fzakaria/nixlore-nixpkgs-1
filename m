From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.reflex: 0.7.6 -> 0.7.7
Date: Thu, 17 Apr 2025 15:30:06 +0000
Message-ID: <399501.patch.8d16c5c5e4f0@nixpkgs.nixlore.dev>
In-Reply-To: <399501@nixpkgs.nixlore.dev>
References: <399501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399501/commits/8d16c5c5e4f09806cf37f2375d7d5096a5e9f402
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/reflex-dev/reflex/compare/refs/tags/v0.7.6...refs/tags/v0.7.7

Changelog: https://github.com/reflex-dev/reflex/releases/tag/v0.7.7
---
 pkgs/development/python-modules/reflex/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index d3919d9b742d..de60d9cb1b54 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -51,16 +51,22 @@
 
 buildPythonPackage rec {
   pname = "reflex";
-  version = "0.7.6";
+  version = "0.7.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "reflex-dev";
     repo = "reflex";
     tag = "v${version}";
-    hash = "sha256-LwonbORSoNKi1dHmKxjI2H3G+ZtEGFSpQGwPi/2lRv4=";
+    hash = "sha256-27sgU9ugSkStDOg64W1RgiqmlbOzrdxg7kz2AztfERA=";
   };
 
+  # For some reason, adding "rich" to pythonRemoveDeps does not work
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail '"rich >=13.0.0,<14.0"' '"rich"'
+  '';
+
   pythonRelaxDeps = [
     "fastapi"
     "gunicorn"
