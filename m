From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.pythonnet: use correct dotnet sdk in fetch-deps
Date: Mon, 02 Dec 2024 00:41:06 +0000
Message-ID: <360923.patch.58c00ebdac71@nixpkgs.nixlore.dev>
In-Reply-To: <360923@nixpkgs.nixlore.dev>
References: <360923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360923/commits/58c00ebdac710f9bf3d5bfad931dbc46c1f4dcb8
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
