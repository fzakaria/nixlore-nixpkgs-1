From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib/types: deprecate types.submodule in favor of types.module
Date: Wed, 29 Jan 2025 10:14:39 +0000
Message-ID: <377718.patch.fe65ecd1adad@nixpkgs.nixlore.dev>
In-Reply-To: <377718@nixpkgs.nixlore.dev>
References: <377718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377718/commits/fe65ecd1adad422de3dfb67432c78022fb62eaa8
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index 8997fd7b91ee..62d6ac5501c2 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -850,9 +850,14 @@ rec {
     };
 
     # A submodule (like typed attribute set). See NixOS manual.
-    submodule = modules: submoduleWith {
+    submodule = deprecated "lib.types.submodule is deprecated, use lib.types.module instead" (modules: submoduleWith {
       shorthandOnlyDefinesConfig = true;
       modules = toList modules;
+    });
+
+    # Shorthand of moduleWith { modules = ...; }
+    module = modules: moduleWith {
+      modules = toList modules;
     };
 
     # A module to be imported in some other part of the configuration.
