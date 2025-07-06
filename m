From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "qtcreator: add missing gtk3 gsettings-schemas"
Date: Sun, 06 Jul 2025 06:31:15 +0000
Message-ID: <422865.patch.5a5390474366@nixpkgs.nixlore.dev>
In-Reply-To: <422865@nixpkgs.nixlore.dev>
References: <422865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422865/commits/5a539047436644a0301ea70ac997dec0ed5b26f4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qtcreator/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index 3d0589530d79..d8dd5c0382a6 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -27,7 +27,6 @@
   rustc-demangle,
   elfutils,
   perf,
-  gtk3,
 }:
 
 stdenv.mkDerivation rec {
@@ -86,7 +85,6 @@ stdenv.mkDerivation rec {
 
   qtWrapperArgs = [
     "--set-default PERFPROFILER_PARSER_FILEPATH ${lib.getBin perf}/bin"
-    "--suffix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}"
   ];
 
   meta = with lib; {
