From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages: warn not to use 'format = "pyproject"'
Date: Wed, 13 Nov 2024 12:08:28 +0000
Message-ID: <355654.patch.a85486a681e0@nixpkgs.nixlore.dev>
In-Reply-To: <355654@nixpkgs.nixlore.dev>
References: <355654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355654/commits/a85486a681e032cd32da1012452465f1a50893a5
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/mk-python-derivation.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 61e0e139af4b..5245cadd1c8b 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -137,7 +137,7 @@ in
 # Several package formats are supported.
 # "setuptools" : Install a common setuptools/distutils based package. This builds a wheel.
 # "wheel" : Install from a pre-compiled wheel.
-# "pyproject": Install a package using a ``pyproject.toml`` file (PEP517). This builds a wheel.
+# "pyproject": [DEPRECATED] Install a package using a ``pyproject.toml`` file (PEP517). This builds a wheel.
 # "egg": Install a package from an egg.
 # "other" : [DEPRECATED] Provide your own buildPhase and installPhase.
 , format ? null
@@ -164,6 +164,7 @@ let
         "other"
     else if format != null then
       lib.warnIf (format == "other") "${namePrefix}${attrs.pname}: `format = \"other\"` is deprecated. Use `pyproject = false` instead."
+      lib.warnIf (format == "pyproject") "${namePrefix}${attrs.pname}: `format = \"pyproject\"` is deprecated. Use `pyproject = true` instead."
       format
     else
       "setuptools";
