From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] exhibit: 1.2.0 -> 1.4.1
Date: Tue, 31 Dec 2024 14:19:23 +0000
Message-ID: <369684.patch.ca54a0b63cbc@nixpkgs.nixlore.dev>
In-Reply-To: <369684@nixpkgs.nixlore.dev>
References: <369684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369684/commits/ca54a0b63cbc6a7f1aaff0bdc8417b179faf3e0f
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/ex/exhibit/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ex/exhibit/package.nix b/pkgs/by-name/ex/exhibit/package.nix
index 73fe81102632..59ab5cceb289 100644
--- a/pkgs/by-name/ex/exhibit/package.nix
+++ b/pkgs/by-name/ex/exhibit/package.nix
@@ -9,24 +9,26 @@
   wrapGAppsHook4,
   desktop-file-utils,
   libadwaita,
+  itstool,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "exhibit";
-  version = "1.2.0";
+  version = "1.4.2";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "Nokse22";
     repo = "Exhibit";
-    rev = "v${version}";
-    hash = "sha256-yNS6q7XbWda2+so9QRS/c4uYaVPo7b4JCite5nzc3Eo=";
+    tag = "v${version}";
+    hash = "sha256-/dug7U8ei+gSdepILLqhnoIBhZ5QZePkREtCUl4p1Hs=";
   };
 
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
+    itstool
     gobject-introspection
     wrapGAppsHook4
     desktop-file-utils
