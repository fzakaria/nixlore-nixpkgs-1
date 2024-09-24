From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cpython: add availableOn helper
Date: Tue, 24 Sep 2024 13:16:07 +0000
Message-ID: <344211.patch.8cbe9a8ca2d8@nixpkgs.nixlore.dev>
In-Reply-To: <344211@nixpkgs.nixlore.dev>
References: <344211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344211/commits/8cbe9a8ca2d8b49ebefb0491f6e6ac9efb88bcd8
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/cpython/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 56e0be3ea59c..d679a4a38bdc 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -655,6 +655,8 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
       nativeBuildInputs = with pkgsBuildBuild.python3.pkgs; [ sphinxHook python-docs-theme ];
     };
 
+    availableOn = platform: !platform.isStatic && lib.meta.availableOn platform self;
+
     tests = passthru.tests // {
       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
