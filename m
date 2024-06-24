From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.vcard: relax python-dateutil
Date: Mon, 24 Jun 2024 17:30:06 +0000
Message-ID: <322221.patch.74e183829018@nixpkgs.nixlore.dev>
In-Reply-To: <322221@nixpkgs.nixlore.dev>
References: <322221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322221/commits/74e183829018075706317c56524d7dd942050b66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vcard/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/vcard/default.nix b/pkgs/development/python-modules/vcard/default.nix
index 26bc716c32ee..a2fe7abb3b3b 100644
--- a/pkgs/development/python-modules/vcard/default.nix
+++ b/pkgs/development/python-modules/vcard/default.nix
@@ -6,6 +6,7 @@
   python-dateutil,
   pythonAtLeast,
   pythonOlder,
+  pythonRelaxDepsHook,
   setuptools,
 }:
 
@@ -23,8 +24,12 @@ buildPythonPackage rec {
     hash = "sha256-cz1WF8LQsyJwcVKMSWmFb6OB/JWyfc2FgcOT3jJ45Cg=";
   };
 
+  pythonRelaxDeps = [ "python-dateutil" ];
+
   build-system = [ setuptools ];
 
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
+
   dependencies = [ python-dateutil ];
 
   nativeCheckInputs = [ pytestCheckHook ];
