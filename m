From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/40] fixup! bazel_7: backport bazel_6 bash fixes for remote execution
Date: Tue, 02 Jan 2024 08:20:24 +0000
Message-ID: <278226.patch.f312e7817072@nixpkgs.nixlore.dev>
In-Reply-To: <278226@nixpkgs.nixlore.dev>
References: <278226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278226/commits/f312e7817072651e01d84f03e9d8dcf89990fa22
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eaa9b995025e3b14dd359c039f68c8af3fca3d75)
---
 .../tools/build-managers/bazel/bazel_7/default.nix           | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
index f3afd6c78b76..11145398d799 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
@@ -244,11 +244,6 @@ stdenv.mkDerivation rec {
       strictActionEnvPatch = defaultShellPath;
     })
 
-    (substituteAll {
-      src = ./actions_path.patch;
-      actionsPathPatch = defaultShellPath;
-    })
-
     # bazel reads its system bazelrc in /etc
     # override this path to a builtin one
     (substituteAll {
