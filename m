From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.copier: add a working update script
Date: Fri, 13 Jun 2025 09:40:33 +0000
Message-ID: <416394.patch.deacfe4954b7@nixpkgs.nixlore.dev>
In-Reply-To: <416394@nixpkgs.nixlore.dev>
References: <416394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416394/commits/deacfe4954b76729298e25dab018450e9bf2308e
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See
https://github.com/nix-community/nixpkgs-update/issues/477#issuecomment-2967686833
for details.
---
 pkgs/development/python-modules/copier/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/copier/default.nix b/pkgs/development/python-modules/copier/default.nix
index 5a6bc6244477..0ec4b1471609 100644
--- a/pkgs/development/python-modules/copier/default.nix
+++ b/pkgs/development/python-modules/copier/default.nix
@@ -12,6 +12,7 @@
   lib,
   mkdocs-material,
   mkdocs-mermaid2-plugin,
+  nix-update-script,
   mkdocstrings,
   packaging,
   pathspec,
@@ -71,6 +72,8 @@ buildPythonPackage rec {
 
   makeWrapperArgs = [ "--suffix PATH : ${lib.makeBinPath [ git ]}" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Library and command-line utility for rendering projects templates";
     homepage = "https://copier.readthedocs.io";
