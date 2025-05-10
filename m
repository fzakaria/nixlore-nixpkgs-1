From: "Timon Schelling" <me@timon.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtcreator: add missing gtk3 gsettings-schemas
Date: Sat, 10 May 2025 17:20:26 +0000
Message-ID: <405950.patch.8098fe9f1ea5@nixpkgs.nixlore.dev>
In-Reply-To: <405950@nixpkgs.nixlore.dev>
References: <405950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405950/commits/8098fe9f1ea5787848745b4224222a11a5468152
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qtcreator depends on gtk3 gsettings-schemas, and their absence causes crashes, such as when creating a new project.
This resolves the issue by adding the required gsettings-schemas to XDG_DATA_DIRS via qtWrapperArgs.
---
 pkgs/development/tools/qtcreator/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index 8a9b6d01ac03..9815d7392dd3 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -27,6 +27,7 @@
   rustc-demangle,
   elfutils,
   perf,
+  gtk3,
 }:
 
 stdenv.mkDerivation rec {
@@ -85,6 +86,7 @@ stdenv.mkDerivation rec {
 
   qtWrapperArgs = [
     "--set-default PERFPROFILER_PARSER_FILEPATH ${lib.getBin perf}/bin"
+    "--suffix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}"
   ];
 
   meta = with lib; {
