From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectorcode: 0.7.4 -> 0.7.7
Date: Tue, 08 Jul 2025 23:28:07 +0000
Message-ID: <423653.patch.ef9a79a35c84@nixpkgs.nixlore.dev>
In-Reply-To: <423653@nixpkgs.nixlore.dev>
References: <423653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423653/commits/ef9a79a35c84ddd09252e7f9f6f47770a80b0244
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Davidyz/VectorCode/compare/refs/tags/0.7.4...refs/tags/0.7.7

Changelog: https://github.com/Davidyz/VectorCode/releases/tag/0.7.7
---
 pkgs/by-name/ve/vectorcode/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index 7af4424e2569..319c25eabba8 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -92,20 +92,23 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "vectorcode";
-  version = "0.7.4";
+  version = "0.7.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Davidyz";
     repo = "VectorCode";
     tag = version;
-    hash = "sha256-N74XBQahUIj0rKJI0emtNvGlG9uYkeHqweppp8fUSLU=";
+    hash = "sha256-c8Wp/bP5KHDN/i2bMyiOQgnHDw8tPbg4IZIQ5Ut4SIo=";
   };
 
   build-system = with python.pkgs; [
     pdm-backend
   ];
 
+  pythonRelaxDeps = [
+    "posthog"
+  ];
   dependencies =
     with python.pkgs;
     [
