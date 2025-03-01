From: "belamu" <26257151+belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nicegui: patch version in pyproject.toml
Date: Sat, 01 Mar 2025 20:21:54 +0000
Message-ID: <386199.patch.a289e2656628@nixpkgs.nixlore.dev>
In-Reply-To: <386199@nixpkgs.nixlore.dev>
References: <386199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386199/commits/a289e26566280a57cd16b0e5cd92fed101c37231
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this patching is also done in the github workflow for publishing
nicegui on pypy. Failing to patch it results in wrong directory names
for static files
---
 pkgs/development/python-modules/nicegui/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/nicegui/default.nix b/pkgs/development/python-modules/nicegui/default.nix
index 214d9570917d..7fe851f3a84d 100644
--- a/pkgs/development/python-modules/nicegui/default.nix
+++ b/pkgs/development/python-modules/nicegui/default.nix
@@ -60,6 +60,15 @@ buildPythonPackage rec {
     hash = "sha256-U7S4JQ92H0SYEpMsMw5inioO6ayQ1/NDA7vnvR4i7Mk=";
   };
 
+  # the version in the pyproject.toml file is always the version (+ "-dev")
+  # before the version in the git tag
+  # this is also fixed in the github publish workflow in the project itself
+  postPatch = ''
+    sed --in-place \
+    's#^version = "[0-9]*\.[0-9]*\.[0-9]*-dev"$#version = "${version}"#' \
+    pyproject.toml
+  '';
+
   build-system = [
     poetry-core
     setuptools
