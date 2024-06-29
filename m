From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.amaranth: 0.4.5 -> 0.5.0
Date: Sat, 29 Jun 2024 09:45:02 +0000
Message-ID: <323333.patch.6e4bf52bfe4d@nixpkgs.nixlore.dev>
In-Reply-To: <323333@nixpkgs.nixlore.dev>
References: <323333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323333/commits/6e4bf52bfe4dca37920501faf39cbb7117ea7ba8
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/amaranth/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/amaranth/default.nix b/pkgs/development/python-modules/amaranth/default.nix
index 1a096f01606f..8f55a6bf0456 100644
--- a/pkgs/development/python-modules/amaranth/default.nix
+++ b/pkgs/development/python-modules/amaranth/default.nix
@@ -6,6 +6,7 @@
   pdm-backend,
   pyvcd,
   jinja2,
+  jschon,
   importlib-resources,
   importlib-metadata,
   git,
@@ -20,14 +21,14 @@
 buildPythonPackage rec {
   pname = "amaranth";
   format = "pyproject";
-  version = "0.4.5";
+  version = "0.5.0";
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "amaranth-lang";
     repo = "amaranth";
     rev = "refs/tags/v${version}";
-    hash = "sha256-g9dn6gUTdFHz9GMWHERsRLWHoI3E7vjuQDK0usbZO7g=";
+    hash = "sha256-+EV2NgYSuCbYTQKeBUN+/D0attfrJ3cso7U6RjLEIbg=";
   };
 
   nativeBuildInputs = [
@@ -39,6 +40,7 @@ buildPythonPackage rec {
     [
       jinja2
       pyvcd
+      jschon
     ]
     ++ lib.optional (pythonOlder "3.9") importlib-resources
     ++ lib.optional (pythonOlder "3.8") importlib-metadata;
