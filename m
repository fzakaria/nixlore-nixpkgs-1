From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.smolagents: fix build by relaxing pillow
Date: Thu, 17 Apr 2025 15:12:35 +0000
Message-ID: <399493.patch.d4b1f5efbdac@nixpkgs.nixlore.dev>
In-Reply-To: <399493@nixpkgs.nixlore.dev>
References: <399493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399493/commits/d4b1f5efbdacc8542215afc3e5f4d9ead7833a7a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/smolagents/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/smolagents/default.nix b/pkgs/development/python-modules/smolagents/default.nix
index 2835fff213cc..ea5a1419f7cd 100644
--- a/pkgs/development/python-modules/smolagents/default.nix
+++ b/pkgs/development/python-modules/smolagents/default.nix
@@ -45,6 +45,10 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "pillow"
+  ];
+
   dependencies = [
     duckduckgo-search
     huggingface-hub
