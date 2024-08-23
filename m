From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/36] addNuGetDeps: print name of package being fetched
Date: Fri, 23 Aug 2024 17:55:03 +0000
Message-ID: <336824.patch.f5e9dd4201a8@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824/commits/f5e9dd4201a889711388fb1d4f8d50db3871153d
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/add-nuget-deps/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
index 2b5e28e2f6b1..613acc8132ac 100644
--- a/pkgs/build-support/dotnet/add-nuget-deps/default.nix
+++ b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
@@ -83,6 +83,8 @@ attrs
         writeShellScript "${finalPackage.name}-fetch-deps" ''
           set -eu
 
+          echo 'fetching dependencies for' ${lib.escapeShellArg finalPackage.name} >&2
+
           export TMPDIR
           TMPDIR=$(mktemp -d -t fetch-deps-${finalPackage.name}.XXXXXX)
           trap 'chmod -R +w "$TMPDIR" && rm -fr "$TMPDIR"' EXIT
