From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] luaPackages.luarocks: add versionCheckHook
Date: Fri, 06 Jun 2025 12:21:16 +0000
Message-ID: <414504.patch.794890dd317e@nixpkgs.nixlore.dev>
In-Reply-To: <414504@nixpkgs.nixlore.dev>
References: <414504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414504/commits/794890dd317e6e56eb7eddee060c432912f8e9e8
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

luarocks being wrapped by luarocks_bootstrap, there can be a confusion
between the 2. Rather than fixing this (since we might use lux anyway),
for now let's make sure both are upgraded at the same time and check
that with `versionCheckHook`.
---
 pkgs/development/lua-modules/overrides.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 54ce81ed2ba4..900c3bee3574 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -50,6 +50,7 @@
   tree-sitter,
   unbound,
   unzip,
+  versionCheckHook,
   vimPlugins,
   yajl,
   zip,
@@ -577,10 +578,14 @@ in
       installShellFiles
       lua
       unzip
+      versionCheckHook
     ];
     # cmake is just to compile packages with "cmake" buildType, not luarocks itself
     dontUseCmakeConfigure = true;
 
+    doInstallCheck = true;
+    versionCheckProgramArg = "--version";
+
     propagatedBuildInputs = [
       zip
       unzip
