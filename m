From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/36] add-nuget-deps: use NUGET_HTTP_CACHE_PATH from user's HOME
Date: Fri, 23 Aug 2024 17:54:58 +0000
Message-ID: <336824.patch.0e5b1ff245cd@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824/commits/0e5b1ff245cd4b03363a7bf093a094de0de1fc13
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/add-nuget-deps/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
index d4cd48de9fe6..2b5e28e2f6b1 100644
--- a/pkgs/build-support/dotnet/add-nuget-deps/default.nix
+++ b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
@@ -87,12 +87,15 @@ attrs
           TMPDIR=$(mktemp -d -t fetch-deps-${finalPackage.name}.XXXXXX)
           trap 'chmod -R +w "$TMPDIR" && rm -fr "$TMPDIR"' EXIT
 
+          export NUGET_HTTP_CACHE_PATH=''${NUGET_HTTP_CACHE_PATH-~/.local/share/NuGet/v3-cache}
+
           HOME=$TMPDIR/home
           mkdir "$HOME"
 
           cd "$TMPDIR"
+
           NIX_BUILD_SHELL="${runtimeShell}" ${nix}/bin/nix-shell \
-            --pure --run 'source "${innerScript}"' "${drv}"
+            --pure --keep NUGET_HTTP_CACHE_PATH --run 'source "${innerScript}"' "${drv}"
         '';
     };
 }
