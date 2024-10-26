From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linode-cli: 5.50.0 -> 5.54.0
Date: Sat, 26 Oct 2024 04:48:46 +0000
Message-ID: <351343.patch.c8fa99e91eef@nixpkgs.nixlore.dev>
In-Reply-To: <351343@nixpkgs.nixlore.dev>
References: <351343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351343/commits/c8fa99e91eefc8b4ee84f30b9c00b8fe61045bf2
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/virtualization/linode-cli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/virtualization/linode-cli/default.nix b/pkgs/tools/virtualization/linode-cli/default.nix
index 5d28513787e8..8a8353ec1dc5 100644
--- a/pkgs/tools/virtualization/linode-cli/default.nix
+++ b/pkgs/tools/virtualization/linode-cli/default.nix
@@ -16,7 +16,7 @@
 }:
 
 let
-  hash = "sha256-IXltDBgabTBDw0y7IXgRGpAWVUyqeJI8EfxkZ5YuQrU=";
+  hash = "sha256-ITsZUjk0O7SvXOsj/sUD99pJPOZvOcLV1I6avV6Jeds=";
   # specVersion taken from: https://www.linode.com/docs/api/openapi.yaml at `info.version`.
   specVersion = "4.176.0";
   specHash = "sha256-P1E8Ga5ckrsw/CX0kxFef5fe8/p/pDCLuleX9wR5l48=";
@@ -29,13 +29,13 @@ in
 
 buildPythonApplication rec {
   pname = "linode-cli";
-  version = "5.50.0";
+  version = "5.54.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "linode_cli";
     inherit version;
-    hash = "sha256-OCnO7Bf2tDnC4g7kYS0WFlV9plAS25GbzRO6mpDYYxk=";
+    hash = hash;
   };
 
   patches = [ ./remove-update-check.patch ];
