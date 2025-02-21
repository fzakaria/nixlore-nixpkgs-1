From: "belamu" <26257151+belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nicegui: patch version in pyproject.toml
Date: Fri, 21 Feb 2025 12:46:45 +0000
Message-ID: <383925.patch.44b993f8534f@nixpkgs.nixlore.dev>
In-Reply-To: <383925@nixpkgs.nixlore.dev>
References: <383925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383925/commits/44b993f8534f0ea6c4113b1efd715c4890ca066e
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
index 064cf5445b08..587f6ce284cd 100644
--- a/pkgs/development/python-modules/nicegui/default.nix
+++ b/pkgs/development/python-modules/nicegui/default.nix
@@ -52,6 +52,15 @@ buildPythonPackage rec {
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
