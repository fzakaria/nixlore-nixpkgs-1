From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] pythonPackages.grpcio-status: disable auto update by nixpkgs-update
Date: Wed, 16 Oct 2024 14:25:10 +0000
Message-ID: <349050.patch.ccfbf42fd543@nixpkgs.nixlore.dev>
In-Reply-To: <349050@nixpkgs.nixlore.dev>
References: <349050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349050/commits/ccfbf42fd5437decc047a4eae9e4231920208b2f
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package should always be updated together with the grpc package to
ensure compatibility.
---
 pkgs/development/python-modules/grpcio-status/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/grpcio-status/default.nix b/pkgs/development/python-modules/grpcio-status/default.nix
index e72822cbd68d..065f4f833ecc 100644
--- a/pkgs/development/python-modules/grpcio-status/default.nix
+++ b/pkgs/development/python-modules/grpcio-status/default.nix
@@ -8,6 +8,9 @@
   pythonOlder,
 }:
 
+# This package should be updated together with the main grpc package and other
+# related python grpc packages.
+# nixpkgs-update: no auto update
 buildPythonPackage rec {
   pname = "grpcio-status";
   version = "1.66.1";
