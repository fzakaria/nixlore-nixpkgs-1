From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tone: 0.1.5 -> 0.2.3
Date: Fri, 13 Dec 2024 20:42:37 +0000
Message-ID: <364325.rc1884521638@nixpkgs.nixlore.dev>
In-Reply-To: <364325.rc1884381939@nixpkgs.nixlore.dev>
References: <364325@nixpkgs.nixlore.dev> <364325.rc1884381939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364325#discussion_r1884521638
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone/package.nix b/pkgs/by-name/to/tone/package.nix
> @@ -22,12 +29,18 @@ buildDotnetModule rec {
>    dotnet-sdk = dotnetCorePackages.sdk_6_0;

Yes, please open an issue upstream, thanks!

You can update to .NET 8 by making these changes:
```diff
-  dotnet-sdk = dotnetCorePackages.sdk_6_0;
+  dotnet-sdk = dotnetCorePackages.sdk_8_0;
+  dotnetFlags = [ "-p:TargetFramework=net8.0" ];
```

Then regenerating the `deps.nix` file with this command: `$(nix-build . -A tone.fetch-deps --no-out-link)`
