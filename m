From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nlopt: add passthru.updateScript
Date: Sun, 23 Mar 2025 22:46:13 +0000
Message-ID: <392544.patch.1d15d511ae79@nixpkgs.nixlore.dev>
In-Reply-To: <392544@nixpkgs.nixlore.dev>
References: <392544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392544/commits/1d15d511ae795718efdeb4c8ee8d2080c0b55d9a
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nlopt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/nlopt/default.nix b/pkgs/development/libraries/nlopt/default.nix
index db7071ba429e..ec5effa6dae3 100644
--- a/pkgs/development/libraries/nlopt/default.nix
+++ b/pkgs/development/libraries/nlopt/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  nix-update-script,
   # Optionally build Python bindings
   withPython ? false,
   python3,
@@ -65,6 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
       'INTERFACE_INCLUDE_DIRECTORIES "''${_IMPORT_PREFIX}/' 'INTERFACE_INCLUDE_DIRECTORIES "'
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://nlopt.readthedocs.io/en/latest/";
     changelog = "https://github.com/stevengj/nlopt/releases/tag/v${finalAttrs.version}";
