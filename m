From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] luaPackages.luarocks_bootstrap: add versionCheckHook
Date: Fri, 06 Jun 2025 12:21:14 +0000
Message-ID: <414504.patch.1007183dc15d@nixpkgs.nixlore.dev>
In-Reply-To: <414504@nixpkgs.nixlore.dev>
References: <414504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414504/commits/1007183dc15d12624103541316a653d63bb23ce8
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since I've seen issues with its version
---
 pkgs/development/tools/misc/luarocks/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/tools/misc/luarocks/default.nix b/pkgs/development/tools/misc/luarocks/default.nix
index 9ad44968d38e..e1d5a641a3b4 100644
--- a/pkgs/development/tools/misc/luarocks/default.nix
+++ b/pkgs/development/tools/misc/luarocks/default.nix
@@ -15,6 +15,7 @@
   which,
   unzip,
   lua,
+  versionCheckHook,
   # for 'luarocks pack'
   zip,
   nix-update-script,
@@ -64,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     installShellFiles
     lua
     unzip
+    versionCheckHook
   ];
 
   buildInputs = [
@@ -107,6 +109,10 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/luarocks";
+  versionCheckProgramArg = "--version";
+
   # unpack hook for src.rock and rockspec files
   setupHook = ./setup-hook.sh;
 
