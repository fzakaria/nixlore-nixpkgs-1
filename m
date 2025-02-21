From: "belamu" <26257151+belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] update postPatch to fit to changed pyproject.toml
Date: Fri, 21 Feb 2025 12:46:42 +0000
Message-ID: <383925.patch.979631394f77@nixpkgs.nixlore.dev>
In-Reply-To: <383925@nixpkgs.nixlore.dev>
References: <383925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383925/commits/979631394f772eec649216fdf55863bc195f52eb
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The postPatch phase creates an error, documented in #383920 due to a change in the pyproject.toml upstream.
This commit fits the replace string to the existing one.
---
 pkgs/development/python-modules/nicegui/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nicegui/default.nix b/pkgs/development/python-modules/nicegui/default.nix
index 10db30115c58..1b29a044d27d 100644
--- a/pkgs/development/python-modules/nicegui/default.nix
+++ b/pkgs/development/python-modules/nicegui/default.nix
@@ -54,7 +54,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail '"setuptools>=30.3.0,<50",' ""
+      --replace-fail '"setuptools>=30.3.0",' ""
   '';
 
   build-system = [
