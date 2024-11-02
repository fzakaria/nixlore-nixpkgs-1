From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] bikeshed: refactor
Date: Sat, 02 Nov 2024 14:30:09 +0000
Message-ID: <353139.patch.da270d4934f0@nixpkgs.nixlore.dev>
In-Reply-To: <353139@nixpkgs.nixlore.dev>
References: <353139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353139/commits/da270d4934f0fe189723ef6450a0c15b48dbc365
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bikeshed/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/bikeshed/default.nix b/pkgs/applications/misc/bikeshed/default.nix
index 64c5ca439829..955da0699299 100644
--- a/pkgs/applications/misc/bikeshed/default.nix
+++ b/pkgs/applications/misc/bikeshed/default.nix
@@ -38,20 +38,18 @@
 buildPythonApplication rec {
   pname = "bikeshed";
   version = "4.2.7";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-vtZ97brCk+fd/HsA2UHdS17o8rJ/VvSOdhg0MHzlCs8=";
   };
 
-  # Relax requirements from "==" to ">="
-  # https://github.com/tabatkins/bikeshed/issues/2178
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "==" ">="
-  '';
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = true;
 
-  propagatedBuildInputs = [
+  dependencies = [
     about-time
     aiofiles
     aiohttp
