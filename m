From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types.deferredModuleWith: allow specialArgs
Date: Thu, 21 Mar 2024 07:18:23 +0000
Message-ID: <297638.patch.1d57563b2151@nixpkgs.nixlore.dev>
In-Reply-To: <297638@nixpkgs.nixlore.dev>
References: <297638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297638/commits/1d57563b2151a864dcf664bde295105c14570ab1
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently using deferredModule crashes if a staticModule imports a module from its config._module.args.

To circumvent this, this PR adds specialArgs as an argument to deferredModuleWith which allows passing importable modules as arguments to the submodules.
---
 lib/types.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 12bf18633e3a..65d0d46a1f4f 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -674,7 +674,7 @@ rec {
     # A module to be imported in some other part of the configuration.
     # `staticModules`' options will be added to the documentation, unlike
     # options declared via `config`.
-    deferredModuleWith = attrs@{ staticModules ? [] }: mkOptionType {
+    deferredModuleWith = attrs@{ staticModules ? [], specialArgs ? {} }: mkOptionType {
       name = "deferredModule";
       description = "module";
       descriptionClass = "noun";
@@ -682,7 +682,7 @@ rec {
       merge = loc: defs: {
         imports = staticModules ++ map (def: lib.setDefaultModuleLocation "${def.file}, via option ${showOption loc}" def.value) defs;
       };
-      inherit (submoduleWith { modules = staticModules; })
+      inherit (submoduleWith { modules = staticModules; inherit specialArgs; })
         getSubOptions
         getSubModules;
       substSubModules = m: deferredModuleWith (attrs // {
