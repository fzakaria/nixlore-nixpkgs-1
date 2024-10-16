From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] pythonPackages.grpcio-reflection: disable auto update by nixpkgs-update
Date: Wed, 16 Oct 2024 14:25:09 +0000
Message-ID: <349050.patch.fbdd33747bb2@nixpkgs.nixlore.dev>
In-Reply-To: <349050@nixpkgs.nixlore.dev>
References: <349050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349050/commits/fbdd33747bb2c8da3cc22959b73affe27d0bc9a1
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package should always be updated together with the grpc package to
ensure compatibility.
---
 pkgs/development/python-modules/grpcio-reflection/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/grpcio-reflection/default.nix b/pkgs/development/python-modules/grpcio-reflection/default.nix
index 35fb1faaeaef..c37492ccf476 100644
--- a/pkgs/development/python-modules/grpcio-reflection/default.nix
+++ b/pkgs/development/python-modules/grpcio-reflection/default.nix
@@ -7,6 +7,9 @@
   protobuf,
 }:
 
+# This package should be updated together with the main grpc package and other
+# related python grpc packages.
+# nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio-reflection";
   version = "1.66.2";
