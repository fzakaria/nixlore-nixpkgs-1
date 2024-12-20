From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet: Avoid double escaping of path
Date: Fri, 20 Dec 2024 13:27:21 +0000
Message-ID: <366820.patch.58949c9acfce@nixpkgs.nixlore.dev>
In-Reply-To: <366820@nixpkgs.nixlore.dev>
References: <366820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366820/commits/58949c9acfce199e3f07fa49acb75fe7206bd202
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Paths with spaces were escaped within the quotes, resulting in situations
like this one:

```
$ nix-shell maintainers/scripts/update.nix --argstr package nexusmods-app
[omitted]
realpath: "'/home/username/my projects/nixpkgs/pkgs/by-name/ne/nexusmods-app/deps.nix'": No such file or directory
```

Co-authored-by: Matt Sturgeon <matt@sturgeon.me.uk>
(cherry picked from commit 49dc2357b83899b7ed753946d7ec100d3ebf8051)
---
 pkgs/build-support/dotnet/add-nuget-deps/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
index 38ed44cdc772..9ea46394e4b1 100644
--- a/pkgs/build-support/dotnet/add-nuget-deps/default.nix
+++ b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
@@ -114,7 +114,8 @@ attrs
 
           # this needs to be before TMPDIR is changed, so the output isn't deleted
           # if it uses mktemp
-          depsFile=$(realpath "''${1:-${lib.escapeShellArg defaultDepsFile}}")
+          ${lib.toShellVars { inherit defaultDepsFile; }}
+          depsFile=$(realpath "''${1:-$defaultDepsFile}")
 
           export TMPDIR
           TMPDIR=$(mktemp -d -t fetch-deps-${lib.escapeShellArg finalPackage.name}.XXXXXX)
