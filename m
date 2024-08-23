From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/36] add-nuget-deps: set HOME outside of nix-shell
Date: Fri, 23 Aug 2024 17:54:57 +0000
Message-ID: <336824.patch.a4189437a39f@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824/commits/a4189437a39ff57c1158541df5d780960da743fe
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/add-nuget-deps/default.nix   | 7 ++++++-
 pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh | 3 ---
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
index 8b06a1e606f5..d4cd48de9fe6 100644
--- a/pkgs/build-support/dotnet/add-nuget-deps/default.nix
+++ b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
@@ -82,11 +82,16 @@ attrs
         in
         writeShellScript "${finalPackage.name}-fetch-deps" ''
           set -eu
+
           export TMPDIR
           TMPDIR=$(mktemp -d -t fetch-deps-${finalPackage.name}.XXXXXX)
           trap 'chmod -R +w "$TMPDIR" && rm -fr "$TMPDIR"' EXIT
+
+          HOME=$TMPDIR/home
+          mkdir "$HOME"
+
           cd "$TMPDIR"
-          NIX_BUILD_SHELL="${runtimeShell}" {nix}/bin/nix-shell \
+          NIX_BUILD_SHELL="${runtimeShell}" ${nix}/bin/nix-shell \
             --pure --run 'source "${innerScript}"' "${drv}"
         '';
     };
diff --git a/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh b/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh
index 259208d1bf16..287d808532df 100644
--- a/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh
+++ b/pkgs/build-support/dotnet/add-nuget-deps/fetch-deps.sh
@@ -1,8 +1,5 @@
 set -e
 
-HOME=$NIX_BUILD_TOP/home
-mkdir "$HOME"
-
 genericBuild
 
 depsFile=$(realpath "${1:-@defaultDepsFile@}")
