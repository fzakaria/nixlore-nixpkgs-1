From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.dataclasses-json: fix poetry 2 compat
Date: Fri, 10 Jan 2025 16:26:50 +0000
Message-ID: <372697.patch.28ed891b95d1@nixpkgs.nixlore.dev>
In-Reply-To: <372697@nixpkgs.nixlore.dev>
References: <372697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372697/commits/28ed891b95d11a33e6ccfe214bf9739756f70f50
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dataclasses-json/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/dataclasses-json/default.nix b/pkgs/development/python-modules/dataclasses-json/default.nix
index 9b1e0aebe73b..1227553fc55e 100644
--- a/pkgs/development/python-modules/dataclasses-json/default.nix
+++ b/pkgs/development/python-modules/dataclasses-json/default.nix
@@ -27,6 +27,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
+      --replace-fail 'documentation =' 'Documentation =' \
       --replace-fail 'version = "0.0.0"' 'version = "${version}"'
   '';
 
