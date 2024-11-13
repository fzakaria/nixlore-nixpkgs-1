From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages: warn not to use 'format = "other"'
Date: Wed, 13 Nov 2024 12:08:26 +0000
Message-ID: <355654.patch.0b5485df5819@nixpkgs.nixlore.dev>
In-Reply-To: <355654@nixpkgs.nixlore.dev>
References: <355654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355654/commits/0b5485df5819fcf103b4f394b27de49745f3f149
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/mk-python-derivation.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 2337b2eaa7c7..61e0e139af4b 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -139,7 +139,7 @@ in
 # "wheel" : Install from a pre-compiled wheel.
 # "pyproject": Install a package using a ``pyproject.toml`` file (PEP517). This builds a wheel.
 # "egg": Install a package from an egg.
-# "other" : Provide your own buildPhase and installPhase.
+# "other" : [DEPRECATED] Provide your own buildPhase and installPhase.
 , format ? null
 
 , meta ? {}
@@ -163,6 +163,7 @@ let
       else
         "other"
     else if format != null then
+      lib.warnIf (format == "other") "${namePrefix}${attrs.pname}: `format = \"other\"` is deprecated. Use `pyproject = false` instead."
       format
     else
       "setuptools";
