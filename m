From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] julia.withPackages: move julia resolve code to its own file
Date: Tue, 08 Oct 2024 22:33:54 +0000
Message-ID: <347361.patch.c61ac9e1ea49@nixpkgs.nixlore.dev>
In-Reply-To: <347361@nixpkgs.nixlore.dev>
References: <347361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347361/commits/c61ac9e1ea49ca6054ae2220fcb934772b40ea1a
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../julia-modules/package-closure.nix         | 98 +------------------
 .../julia-modules/resolve_packages.jl         | 91 +++++++++++++++++
 2 files changed, 93 insertions(+), 96 deletions(-)
 create mode 100644 pkgs/development/julia-modules/resolve_packages.jl

diff --git a/pkgs/development/julia-modules/package-closure.nix b/pkgs/development/julia-modules/package-closure.nix
index f02ef8620f2b..8bbc1a73d22e 100644
--- a/pkgs/development/julia-modules/package-closure.nix
+++ b/pkgs/development/julia-modules/package-closure.nix
@@ -10,101 +10,6 @@
 }:
 
 let
-  resolveCode = ''
-    import Pkg.API: handle_package_input!
-    import Pkg.Types: PRESERVE_NONE, UUID, VersionSpec, project_deps_resolve!, registry_resolve!, stdlib_resolve!, ensure_resolved
-    import Pkg.Operations: _resolve, assert_can_add, update_package_add
-    import TOML
-
-    foreach(handle_package_input!, pkgs)
-
-    # The handle_package_input! call above clears pkg.path, so we have to apply package overrides after
-    overrides = Dict{String, String}(${builtins.concatStringsSep ", " (lib.mapAttrsToList (name: path: ''"${name}" => "${path}"'') packageOverrides)})
-    println("Package overrides: ")
-    println(overrides)
-    for pkg in pkgs
-      if pkg.name in keys(overrides)
-        pkg.path = overrides[pkg.name]
-
-        # Try to read the UUID from $(pkg.path)/Project.toml. If successful, put the package into ctx.env.project.deps.
-        # This is necessary for the ensure_resolved call below to succeed, and will allow us to use an override even
-        # if it does not appear in the registry.
-        # See https://github.com/NixOS/nixpkgs/issues/279853
-        project_toml = joinpath(pkg.path, "Project.toml")
-        if isfile(project_toml)
-          toml_data = TOML.parsefile(project_toml)
-          if haskey(toml_data, "uuid")
-            ctx.env.project.deps[pkg.name] = UUID(toml_data["uuid"])
-          end
-        end
-      end
-    end
-
-    project_deps_resolve!(ctx.env, pkgs)
-    registry_resolve!(ctx.registries, pkgs)
-    stdlib_resolve!(pkgs)
-    ensure_resolved(ctx, ctx.env.manifest, pkgs, registry=true)
-
-    assert_can_add(ctx, pkgs)
-
-    for (i, pkg) in pairs(pkgs)
-        entry = Pkg.Types.manifest_info(ctx.env.manifest, pkg.uuid)
-        is_dep = any(uuid -> uuid == pkg.uuid, [uuid for (name, uuid) in ctx.env.project.deps])
-        pkgs[i] = update_package_add(ctx, pkg, entry, is_dep)
-    end
-
-    foreach(pkg -> ctx.env.project.deps[pkg.name] = pkg.uuid, pkgs)
-
-    # Save the original pkgs for later. We might need to augment it with the weak dependencies
-    orig_pkgs = pkgs
-
-    pkgs, deps_map = _resolve(ctx.io, ctx.env, ctx.registries, pkgs, PRESERVE_NONE, ctx.julia_version)
-
-    if VERSION >= VersionNumber("1.9")
-        while true
-            # Check for weak dependencies, which appear on the RHS of the deps_map but not in pkgs.
-            # Build up weak_name_to_uuid
-            uuid_to_name = Dict()
-            for pkg in pkgs
-                uuid_to_name[pkg.uuid] = pkg.name
-            end
-            weak_name_to_uuid = Dict()
-            for (uuid, deps) in pairs(deps_map)
-                for (dep_name, dep_uuid) in pairs(deps)
-                    if !haskey(uuid_to_name, dep_uuid)
-                        weak_name_to_uuid[dep_name] = dep_uuid
-                    end
-                end
-            end
-
-            if isempty(weak_name_to_uuid)
-                break
-            end
-
-            # We have nontrivial weak dependencies, so add each one to the initial pkgs and then re-run _resolve
-            println("Found weak dependencies: $(keys(weak_name_to_uuid))")
-
-            orig_uuids = Set([pkg.uuid for pkg in orig_pkgs])
-
-            for (name, uuid) in pairs(weak_name_to_uuid)
-                if uuid in orig_uuids
-                    continue
-                end
-
-                pkg = PackageSpec(name, uuid)
-
-                push!(orig_uuids, uuid)
-                push!(orig_pkgs, pkg)
-                ctx.env.project.deps[name] = uuid
-                entry = Pkg.Types.manifest_info(ctx.env.manifest, uuid)
-                orig_pkgs[length(orig_pkgs)] = update_package_add(ctx, pkg, entry, false)
-            end
-
-            global pkgs, deps_map = _resolve(ctx.io, ctx.env, ctx.registries, orig_pkgs, PRESERVE_NONE, ctx.julia_version)
-        end
-    end
-  '';
-
   juliaExpression = packageNames: ''
     import Pkg
     Pkg.Registry.add(Pkg.RegistrySpec(path="${augmentedRegistry}"))
@@ -125,7 +30,8 @@ let
 
     ctx = Context()
 
-    ${resolveCode}
+    overrides = Dict{String, String}(${builtins.concatStringsSep ", " (lib.mapAttrsToList (name: path: ''"${name}" => "${path}"'') packageOverrides)})
+    ${builtins.readFile ./resolve_packages.jl}
 
     open(ENV["out"], "w") do io
       for spec in pkgs
diff --git a/pkgs/development/julia-modules/resolve_packages.jl b/pkgs/development/julia-modules/resolve_packages.jl
new file mode 100644
index 000000000000..699f457d25fb
--- /dev/null
+++ b/pkgs/development/julia-modules/resolve_packages.jl
@@ -0,0 +1,91 @@
+import Pkg.API: handle_package_input!
+import Pkg.Types: PRESERVE_NONE, UUID, VersionSpec, project_deps_resolve!, registry_resolve!, stdlib_resolve!, ensure_resolved
+import Pkg.Operations: _resolve, assert_can_add, update_package_add
+import TOML
+
+foreach(handle_package_input!, pkgs)
+
+# The handle_package_input! call above clears pkg.path, so we have to apply package overrides after
+println("Package overrides: ")
+println(overrides)
+for pkg in pkgs
+    if pkg.name in keys(overrides)
+        pkg.path = overrides[pkg.name]
+
+        # Try to read the UUID from $(pkg.path)/Project.toml. If successful, put the package into ctx.env.project.deps.
+        # This is necessary for the ensure_resolved call below to succeed, and will allow us to use an override even
+        # if it does not appear in the registry.
+        # See https://github.com/NixOS/nixpkgs/issues/279853
+        project_toml = joinpath(pkg.path, "Project.toml")
+        if isfile(project_toml)
+            toml_data = TOML.parsefile(project_toml)
+            if haskey(toml_data, "uuid")
+                ctx.env.project.deps[pkg.name] = UUID(toml_data["uuid"])
+            end
+        end
+    end
+end
+
+project_deps_resolve!(ctx.env, pkgs)
+registry_resolve!(ctx.registries, pkgs)
+stdlib_resolve!(pkgs)
+ensure_resolved(ctx, ctx.env.manifest, pkgs, registry=true)
+
+assert_can_add(ctx, pkgs)
+
+for (i, pkg) in pairs(pkgs)
+    entry = Pkg.Types.manifest_info(ctx.env.manifest, pkg.uuid)
+    is_dep = any(uuid -> uuid == pkg.uuid, [uuid for (name, uuid) in ctx.env.project.deps])
+    pkgs[i] = update_package_add(ctx, pkg, entry, is_dep)
+end
+
+foreach(pkg -> ctx.env.project.deps[pkg.name] = pkg.uuid, pkgs)
+
+# Save the original pkgs for later. We might need to augment it with the weak dependencies
+orig_pkgs = pkgs
+
+pkgs, deps_map = _resolve(ctx.io, ctx.env, ctx.registries, pkgs, PRESERVE_NONE, ctx.julia_version)
+
+if VERSION >= VersionNumber("1.9")
+    while true
+        # Check for weak dependencies, which appear on the RHS of the deps_map but not in pkgs.
+        # Build up weak_name_to_uuid
+        uuid_to_name = Dict()
+        for pkg in pkgs
+            uuid_to_name[pkg.uuid] = pkg.name
+        end
+        weak_name_to_uuid = Dict()
+        for (uuid, deps) in pairs(deps_map)
+            for (dep_name, dep_uuid) in pairs(deps)
+                if !haskey(uuid_to_name, dep_uuid)
+                    weak_name_to_uuid[dep_name] = dep_uuid
+                end
+            end
+        end
+
+        if isempty(weak_name_to_uuid)
+            break
+        end
+
+        # We have nontrivial weak dependencies, so add each one to the initial pkgs and then re-run _resolve
+        println("Found weak dependencies: $(keys(weak_name_to_uuid))")
+
+        orig_uuids = Set([pkg.uuid for pkg in orig_pkgs])
+
+        for (name, uuid) in pairs(weak_name_to_uuid)
+            if uuid in orig_uuids
+                continue
+            end
+
+            pkg = PackageSpec(name, uuid)
+
+            push!(orig_uuids, uuid)
+            push!(orig_pkgs, pkg)
+            ctx.env.project.deps[name] = uuid
+            entry = Pkg.Types.manifest_info(ctx.env.manifest, uuid)
+            orig_pkgs[length(orig_pkgs)] = update_package_add(ctx, pkg, entry, false)
+        end
+
+        global pkgs, deps_map = _resolve(ctx.io, ctx.env, ctx.registries, orig_pkgs, PRESERVE_NONE, ctx.julia_version)
+    end
+end
