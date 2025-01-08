From: "Philipp Joram" <nixpkgs@phijor.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gittyup: Fix generation of HTML docs from Markdown files
Date: Wed, 08 Jan 2025 12:53:02 +0000
Message-ID: <372123.patch.ddccad3800e7@nixpkgs.nixlore.dev>
In-Reply-To: <372123@nixpkgs.nixlore.dev>
References: <372123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372123/commits/ddccad3800e7e9b28c153dc46cfc64cb3733faa6
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cmark` is needed to generate documentation at build time.
---
 pkgs/applications/version-management/gittyup/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/gittyup/default.nix b/pkgs/applications/version-management/gittyup/default.nix
index 8794e5013b28..f7b8f79782b8 100644
--- a/pkgs/applications/version-management/gittyup/default.nix
+++ b/pkgs/applications/version-management/gittyup/default.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
+    cmark
     ninja
     pkg-config
     wrapQtAppsHook
