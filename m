From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.drf-spectacular: add optional-dependencies for sidecar extra
Date: Tue, 22 Oct 2024 10:08:07 +0000
Message-ID: <350447.patch.cdfd00bf8347@nixpkgs.nixlore.dev>
In-Reply-To: <350447@nixpkgs.nixlore.dev>
References: <350447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350447/commits/cdfd00bf8347ff6d03ab357390c7c372b080e5b5
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/drf-spectacular/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/drf-spectacular/default.nix b/pkgs/development/python-modules/drf-spectacular/default.nix
index cb9adc54051d..546e672dd938 100644
--- a/pkgs/development/python-modules/drf-spectacular/default.nix
+++ b/pkgs/development/python-modules/drf-spectacular/default.nix
@@ -93,6 +93,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "drf_spectacular" ];
 
+  optional-dependencies.sidecar = [ drf-spectacular-sidecar ];
+
   meta = with lib; {
     description = "Sane and flexible OpenAPI 3 schema generation for Django REST framework";
     homepage = "https://github.com/tfranzel/drf-spectacular";
