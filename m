From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Update note under `buildDotnetModule` to reflect actual behaviour
Date: Tue, 25 Jun 2024 19:52:53 +0000
Message-ID: <322184.c2189853168@nixpkgs.nixlore.dev>
In-Reply-To: <322184@nixpkgs.nixlore.dev>
References: <322184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322184#issuecomment-2189853168
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, I can get it to write even to a missing `nugetDeps` file with a small change:

```
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 7b88b16064bc..3c174946ae41 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -15,7 +15,7 @@
 , runtimeShellPackage
 }:
 
-{ name ? "${args.pname}-${args.version}"
+{ name ? "${_args.pname}-${_args.version}"
 , pname ? name
 , enableParallelBuilding ? true
 , doCheck ? false
@@ -85,9 +85,11 @@
   # The dotnet runtime to use.
 , dotnet-runtime ? dotnetCorePackages.runtime_6_0
 , ...
-} @ args:
+} @ _args:
 
 let
+  args = removeAttrs _args [ "nugetDeps" ];
+
   projectFiles =
     lib.optionals (projectFile != null) (lib.toList projectFile);
   testProjectFiles =
```

I could do that with future work and then update the docs again.  

I'll have to check for derivations using that variable, and it will require a rebuild of all dotnet packages.
