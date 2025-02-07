From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] liborcus: fix and enable strictDeps
Date: Fri, 07 Feb 2025 09:38:26 +0000
Message-ID: <380041.patch.cddf3efbe92e@nixpkgs.nixlore.dev>
In-Reply-To: <380041@nixpkgs.nixlore.dev>
References: <380041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380041/commits/cddf3efbe92e4a17a99aa7bab3e1fb71eadb670e
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liborcus/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/liborcus/package.nix b/pkgs/by-name/li/liborcus/package.nix
index 4e3a48d10b8b..2a4a0910caa9 100644
--- a/pkgs/by-name/li/liborcus/package.nix
+++ b/pkgs/by-name/li/liborcus/package.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
+    python3.pythonOnBuildForHost
   ];
 
   buildInputs = [
@@ -35,6 +36,8 @@ stdenv.mkDerivation rec {
     zlib
   ];
 
+  strictDeps = true;
+
   meta = with lib; {
     description = "Collection of parsers and import filters for spreadsheet documents";
     homepage = "https://gitlab.com/orcus/orcus";
