From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.pythonnet: use correct dotnet sdk in fetch-deps
Date: Tue, 03 Dec 2024 12:47:08 +0000
Message-ID: <361438.patch.ac05f29ce910@nixpkgs.nixlore.dev>
In-Reply-To: <361438@nixpkgs.nixlore.dev>
References: <361438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361438/commits/ac05f29ce91033796ecf9c7dea8cc3d2f378f8bb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 58c00ebdac710f9bf3d5bfad931dbc46c1f4dcb8)
---
 pkgs/development/python-modules/pythonnet/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pythonnet/default.nix b/pkgs/development/python-modules/pythonnet/default.nix
index ef97c0e1c477..2cadb7777415 100644
--- a/pkgs/development/python-modules/pythonnet/default.nix
+++ b/pkgs/development/python-modules/pythonnet/default.nix
@@ -28,6 +28,7 @@ let
     projectFile = "src/runtime/Python.Runtime.csproj";
     testProjectFile = "src/testing/Python.Test.csproj";
     nugetDeps = ./deps.nix;
+    dotnet-sdk = dotnet-sdk_6;
   };
 in
 buildPythonPackage {
