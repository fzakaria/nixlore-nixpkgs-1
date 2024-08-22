From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: august 2024 upgrades
Date: Thu, 22 Aug 2024 21:37:04 +0000
Message-ID: <335969.rc1727932632@nixpkgs.nixlore.dev>
In-Reply-To: <335969.rc1726715252@nixpkgs.nixlore.dev>
References: <335969@nixpkgs.nixlore.dev> <335969.rc1726715252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335969#discussion_r1727932632
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
> @@ -1,9 +1,9 @@
>  { lib, fetchFromGitHub, buildDotnetModule, dotnetCorePackages, stdenvNoCC, testers, roslyn-ls, jq }:
>  let
>    pname = "roslyn-ls";
> -  dotnet-sdk = dotnetCorePackages.sdk_9_0;
> +  dotnet-sdk = with dotnetCorePackages; combinePackages [ sdk_6_0 sdk_7_0 sdk_8_0 sdk_9_0 ];

This might be an option:

```
diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
index 3207eea29d09..5f5096f28f4d 100644
--- a/pkgs/by-name/ro/roslyn-ls/package.nix
+++ b/pkgs/by-name/ro/roslyn-ls/package.nix
@@ -1,9 +1,9 @@
 { lib, fetchFromGitHub, buildDotnetModule, dotnetCorePackages, stdenvNoCC, testers, roslyn-ls, jq }:
 let
   pname = "roslyn-ls";
-  dotnet-sdk = with dotnetCorePackages; combinePackages [ sdk_6_0 sdk_7_0 sdk_8_0 sdk_9_0 ];
+  dotnet-sdk = dotnetCorePackages.sdk_9_0;
   # need sdk on runtime as well
-  dotnet-runtime = dotnetCorePackages.sdk_9_0;
+  dotnet-runtime = dotnet-sdk;
 
   project = "Microsoft.CodeAnalysis.LanguageServer";
 in
@@ -45,6 +45,14 @@ buildDotnetModule rec {
     # see this comment: https://github.com/NixOS/nixpkgs/pull/318497#issuecomment-2256096471
     # we can remove below line after https://github.com/dotnet/roslyn/issues/73439 is fixed
     "-p:UsingToolMicrosoftNetCompilers=false"
+    # force everything to net9.0
+    "-p:NetRoslyn=net9.0"
+    "-p:NetRoslynSourceBuild=net9.0"
+    "-p:NetRoslynAll=net9.0"
+    "-p:NetRoslynBuildHostNetCoreVersion=net9.0"
+    "-p:NetRoslynNext=net9.0"
+    "-p:NetVSCode=net9.0"
+    "-p:NetVSShared=net9.0"
   ];
 
   # two problems solved here:
```

@konradmalik what would you think of that?  it allows all the reference dependencies to be removed.
