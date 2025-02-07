From: "Jost Alemann" <jost_alemann@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yazi, yazi-unwrapped: 0.4.2 -> 25.2.7
Date: Fri, 07 Feb 2025 12:28:47 +0000
Message-ID: <380072.patch.8248e1561565@nixpkgs.nixlore.dev>
In-Reply-To: <380072@nixpkgs.nixlore.dev>
References: <380072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380072/commits/8248e156156520628773d0e8349d0537c31f7c0e
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi-unwrapped/package.nix | 8 ++++----
 pkgs/by-name/ya/yazi/package.nix           | 6 +++---
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ya/yazi-unwrapped/package.nix b/pkgs/by-name/ya/yazi-unwrapped/package.nix
index a9a79b12a5f7..045291a208ec 100644
--- a/pkgs/by-name/ya/yazi-unwrapped/package.nix
+++ b/pkgs/by-name/ya/yazi-unwrapped/package.nix
@@ -11,21 +11,21 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "yazi";
-  version = "0.4.2";
+  version = "25.2.7";
 
   src = fetchFromGitHub {
     owner = "sxyazi";
     repo = "yazi";
     rev = "v${version}";
-    hash = "sha256-2fBajVFpmgNHb90NbK59yUeaYLWR7rhQxpce9Tq1uQU=";
+    hash = "sha256-f8+C+L8eOugnyx4Zm2y3qAXH33BsI5F1JWecigPKuMg=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-WViLfoPOFQz2zod2ZSWgmX5VqYiXKvdBUUqPPt9ereE=";
+  cargoHash = "sha256-7ARj5TNZm//CfkOczqaaoY1KjpXpr5dtSvdUNygpL6U=";
 
   env.YAZI_GEN_COMPLETIONS = true;
   env.VERGEN_GIT_SHA = "Nixpkgs";
-  env.VERGEN_BUILD_DATE = "2024-12-20";
+  env.VERGEN_BUILD_DATE = "2025-02-07";
 
   nativeBuildInputs = [ installShellFiles ];
   buildInputs = [ rust-jemalloc-sys ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Foundation ];
diff --git a/pkgs/by-name/ya/yazi/package.nix b/pkgs/by-name/ya/yazi/package.nix
index fbf4e408a6fe..7e63139196c4 100644
--- a/pkgs/by-name/ya/yazi/package.nix
+++ b/pkgs/by-name/ya/yazi/package.nix
@@ -37,7 +37,7 @@
   settings ? { },
   plugins ? { },
   flavors ? { },
-  initLua ? null,
+  mainLua ? null,
 }:
 
 let
@@ -52,7 +52,7 @@ let
   ];
 
   configHome =
-    if (settings == { } && initLua == null && plugins == { } && flavors == { }) then
+    if (settings == { } && mainLua == null && plugins == { } && flavors == { }) then
       null
     else
       runCommand "YAZI_CONFIG_HOME" { } ''
@@ -79,7 +79,7 @@ let
         ''}
 
 
-        ${lib.optionalString (initLua != null) "ln -s ${initLua} $out/init.lua"}
+        ${lib.optionalString (mainLua != null) "ln -s ${mainLua} $out/main.lua"}
       '';
 in
 runCommand yazi-unwrapped.name
