From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.hass-client: fix package version
Date: Mon, 16 Dec 2024 23:59:05 +0000
Message-ID: <365730.patch.aaa65e08c493@nixpkgs.nixlore.dev>
In-Reply-To: <365730@nixpkgs.nixlore.dev>
References: <365730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365730/commits/aaa65e08c4932e05ede7d78411435088fe971571
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version in pyproject.toml is fixed and only gets patched in the
release step.
---
 pkgs/development/python-modules/hass-client/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/hass-client/default.nix b/pkgs/development/python-modules/hass-client/default.nix
index 29b1a94965c2..b11a877583f2 100644
--- a/pkgs/development/python-modules/hass-client/default.nix
+++ b/pkgs/development/python-modules/hass-client/default.nix
@@ -22,6 +22,11 @@ buildPythonPackage rec {
     hash = "sha256-FA3acaXLWcBMDsabLPxVk6EArSxcTAnmFeO1ixTXB1Q=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "1.0.0" "${version}"
+  '';
+
   build-system = [
     setuptools
   ];
