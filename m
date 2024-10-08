From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] julia.withPackages: use 4-space indentation for consistency
Date: Tue, 08 Oct 2024 22:33:56 +0000
Message-ID: <347361.patch.f94050dd2477@nixpkgs.nixlore.dev>
In-Reply-To: <347361@nixpkgs.nixlore.dev>
References: <347361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347361/commits/f94050dd247799478ef2c52d7178448cb2e1e17f
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../julia-modules/package-closure.nix         | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/julia-modules/package-closure.nix b/pkgs/development/julia-modules/package-closure.nix
index 8bbc1a73d22e..8bc9e2774d81 100644
--- a/pkgs/development/julia-modules/package-closure.nix
+++ b/pkgs/development/julia-modules/package-closure.nix
@@ -19,7 +19,7 @@ let
     input = ${lib.generators.toJSON {} packageNames}
 
     if isfile("extra_package_names.txt")
-      append!(input, readlines("extra_package_names.txt"))
+        append!(input, readlines("extra_package_names.txt"))
     end
 
     input = unique(input)
@@ -34,17 +34,17 @@ let
     ${builtins.readFile ./resolve_packages.jl}
 
     open(ENV["out"], "w") do io
-      for spec in pkgs
-        println(io, "- name: " * spec.name)
-        println(io, "  uuid: " * string(spec.uuid))
-        println(io, "  version: " * string(spec.version))
-        if endswith(spec.name, "_jll") && haskey(deps_map, spec.uuid)
-          println(io, "  depends_on: ")
-          for (dep_name, dep_uuid) in pairs(deps_map[spec.uuid])
-            println(io, "    \"$(dep_name)\": \"$(dep_uuid)\"")
-          end
+        for spec in pkgs
+            println(io, "- name: " * spec.name)
+            println(io, "  uuid: " * string(spec.uuid))
+            println(io, "  version: " * string(spec.version))
+            if endswith(spec.name, "_jll") && haskey(deps_map, spec.uuid)
+                println(io, "  depends_on: ")
+                for (dep_name, dep_uuid) in pairs(deps_map[spec.uuid])
+                    println(io, "    \"$(dep_name)\": \"$(dep_uuid)\"")
+                end
+            end
         end
-      end
     end
   '';
 in
