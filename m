From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] beamPackages.mixRelease: Make determinism toggleable
Date: Thu, 30 Nov 2023 21:24:27 +0000
Message-ID: <271288.patch.1a510904963d@nixpkgs.nixlore.dev>
In-Reply-To: <271288@nixpkgs.nixlore.dev>
References: <271288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271288/commits/1a510904963d83ebe2615c87b9c3ac43f2469669
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/build-mix.nix   | 6 +++++-
 pkgs/development/beam-modules/mix-release.nix | 7 ++++++-
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index a0e088a024ee..d61b5e91556b 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -6,6 +6,10 @@
 , buildInputs ? [ ]
 , nativeBuildInputs ? [ ]
 , erlangCompilerOptions ? [ ]
+  # Deterministic Erlang builds remove full system paths from debug information
+  # among other things to keep builds more reproducible. See their docs for more:
+  # https://www.erlang.org/doc/man/compile
+, erlangDeterministicBuilds ? true
 , beamDeps ? [ ]
 , propagatedBuildInputs ? [ ]
 , postPatch ? ""
@@ -35,7 +39,7 @@ let
 
     ERL_COMPILER_OPTIONS =
       let
-        options = [ "deterministic" ] ++ erlangCompilerOptions;
+        options = erlangCompilerOptions ++ lib.optionals erlangDeterministicBuilds [ "deterministic" ];
       in
       "[${lib.concatStringsSep "," options}]";
 
diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index b25c609bd3bc..a762b8e0bc2e 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -33,6 +33,11 @@
   # See https://www.erlang.org/doc/man/compile
 , erlangCompilerOptions ? [ ]
 
+  # Deterministic Erlang builds remove full system paths from debug information
+  # among other things to keep builds more reproducible. See their docs for more:
+  # https://www.erlang.org/doc/man/compile
+, erlangDeterministicBuilds ? true
+
   # Mix dependencies provided as a fixed output derivation
 , mixFodDeps ? null
 
@@ -100,7 +105,7 @@ stdenv.mkDerivation (overridable // {
 
   ERL_COMPILER_OPTIONS =
     let
-      options = [ "deterministic" ] ++ erlangCompilerOptions;
+      options = erlangCompilerOptions ++ lib.optionals erlangDeterministicBuilds [ "deterministic" ];
     in
     "[${lib.concatStringsSep "," options}]";
 
