From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.pycrdt: add updateScript
Date: Mon, 12 Aug 2024 03:43:10 +0000
Message-ID: <334052.patch.0877a48aa62f@nixpkgs.nixlore.dev>
In-Reply-To: <334052@nixpkgs.nixlore.dev>
References: <334052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334052/commits/0877a48aa62ff674df43ff67f4ce4c8601cd6b74
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycrdt/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pycrdt/default.nix b/pkgs/development/python-modules/pycrdt/default.nix
index 6ae1c9c5bd6c..070daf1fdad4 100644
--- a/pkgs/development/python-modules/pycrdt/default.nix
+++ b/pkgs/development/python-modules/pycrdt/default.nix
@@ -11,6 +11,7 @@
   pytestCheckHook,
   trio,
   y-py,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -49,6 +50,8 @@ buildPythonPackage rec {
     y-py
   ];
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = with lib; {
     description = "CRDTs based on Yrs";
     homepage = "https://github.com/jupyter-server/pycrdt";
