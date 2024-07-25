From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beamPackages.mixRelease: support named releases
Date: Thu, 25 Jul 2024 05:39:22 +0000
Message-ID: <329828.patch.427bcae6229c@nixpkgs.nixlore.dev>
In-Reply-To: <329828@nixpkgs.nixlore.dev>
References: <329828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329828/commits/427bcae6229c8549362309dd15134934c4915e45
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/mix-release.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index a762b8e0bc2e..374ea9329030 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -26,6 +26,9 @@
 , enableDebugInfo ? false
 , mixEnv ? "prod"
 , compileFlags ? [ ]
+  # Build a particular named release.
+  # see https://hexdocs.pm/mix/1.12/Mix.Tasks.Release.html#content
+, mixReleaseName ? ""
 
   # Options to be passed to the Erlang compiler. As documented in the reference
   # manual, these must be valid Erlang terms. They will be turned into an
@@ -175,7 +178,7 @@ stdenv.mkDerivation (overridable // {
   installPhase = attrs.installPhase or ''
     runHook preInstall
 
-    mix release --no-deps-check --path "$out"
+    mix release ${mixReleaseName} --no-deps-check --path "$out"
 
     runHook postInstall
   '';
