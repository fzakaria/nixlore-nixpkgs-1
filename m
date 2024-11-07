From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] home-assistant-chip-core: fix native dependencies
Date: Thu, 07 Nov 2024 12:23:29 +0000
Message-ID: <354218.patch.e31028aaa064@nixpkgs.nixlore.dev>
In-Reply-To: <354218@nixpkgs.nixlore.dev>
References: <354218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354218/commits/e31028aaa06489a2b87b2c380cf583d1cac4775f
X-GitHub-Login: yadokani389
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These get lost when chip-wheels is compressed, and need to be recovered
in chip-core to be picked up properly by refscan.
---
 .../python-modules/home-assistant-chip-core/default.nix         | 2 +-
 .../python-modules/home-assistant-chip-wheels/default.nix       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/home-assistant-chip-core/default.nix b/pkgs/development/python-modules/home-assistant-chip-core/default.nix
index a46676b443be..229f6867d38c 100644
--- a/pkgs/development/python-modules/home-assistant-chip-core/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-core/default.nix
@@ -44,7 +44,7 @@ buildPythonPackage rec {
     deprecation
     mobly
     pygobject3
-  ];
+  ] ++ home-assistant-chip-wheels.propagatedBuildInputs;
 
   pythonNamespaces = [
     "chip"
diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
index b7eca194d13c..caec0be06cbf 100644
--- a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
@@ -118,7 +118,7 @@ stdenv.mkDerivation rec {
     yapf
   ];
 
-  buildInputs = [
+  propagatedBuildInputs = [
     openssl
     glib
     libnl
