From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule seems to break when specifying the projectFile and setting packNupkg=true?
Date: Thu, 19 Jun 2025 17:47:45 +0000
Message-ID: <283430.c2988798335@nixpkgs.nixlore.dev>
In-Reply-To: <283430@nixpkgs.nixlore.dev>
References: <283430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283430#issuecomment-2988798335
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug into this a bit, and this does fix it:

```
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
index 8b731b4feab1..0b33bee28e29 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
@@ -79,6 +79,7 @@ dotnetInstallHook() {
                    --no-restore \
                    --no-build \
                    --runtime "$runtimeId" \
+                   -p:RuntimeIdentifier="$runtimeId" \
                    "${dotnetPackFlagsArray[@]}" \
                    "${dotnetFlagsArray[@]}"
         done
diff --git a/pkgs/test/dotnet/project-references/default.nix b/pkgs/test/dotnet/project-references/default.nix
index 19f111322975..130aa31ea58b 100644
--- a/pkgs/test/dotnet/project-references/default.nix
+++ b/pkgs/test/dotnet/project-references/default.nix
@@ -24,6 +24,8 @@ let
     inherit nugetDeps;
     env.TargetFramework = TargetFramework;
 
+    projectFile = "Library.csproj";
+
     packNupkg = true;
   };
 
@@ -33,6 +35,8 @@ let
     inherit nugetDeps;
     env.TargetFramework = TargetFramework;
 
+    projectFile = "Application.csproj";
+
     projectReferences = [ library ];
   };
 in
```

The problem seems to be that `dotnet pack` uses `--runtime` to set `RuntimeIdentifiers` (it inherits this behaviour from `dotnet restore`), while `dotnet build` uses it to set `RuntimeIdentifier`.

Apparently `dotnet restore` is supposed to support multiple `--runtime` flags, but it's been broken since 2019 (https://github.com/dotnet/sdk/issues/3843).

Unfortunately the fix above breaks when you _don't_ set `projectFile`, because of this hack:

```
            if [[ $projectFile == *.csproj || -n ${dotnetSelfContainedBuild-} ]]; then
                runtimeIdFlagsArray+=("--runtime" "$runtimeId")
            fi
```

I believe that hack was meant to fix the case where there's a solution in the root dir:

```
Microsoft.NET.Sdk.Solution.targets(27,5): error NETSDK1134: Building a solution with a specific RuntimeIdentifier is not supported. If you would like to publish for a single RID, specify the RID at the individual project level instead. [tmp.sln]
```

I'll have to think about how to fix this and run some tests on the dotnet packages in nixpkgs.

Edit: I found a 4 year old bug about it: https://github.com/dotnet/sdk/issues/13983.
