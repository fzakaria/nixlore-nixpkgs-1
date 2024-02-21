From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lubelogger: init at 1.2.1
Date: Wed, 21 Feb 2024 21:25:35 +0000
Message-ID: <283610.rc1498329828@nixpkgs.nixlore.dev>
In-Reply-To: <283610.patch.9cb400c135e6@nixpkgs.nixlore.dev>
References: <283610@nixpkgs.nixlore.dev> <283610.patch.9cb400c135e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283610#discussion_r1498329828
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lubelogger/package.nix b/pkgs/by-name/lu/lubelogger/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  projectFile = "CarCareTracker.sln";
> +  nugetDeps = ./deps.nix; # File generated with `nix-build -A package.passthru.fetch-deps`.
> +
> +  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-runtime = dotnetCorePackages.aspnetcore_8_0;
> +
> +  makeWrapperArgs = [
> +    "--set DOTNET_CONTENTROOT ${placeholder "out"}/lib/lubelog"

```
Unhandled exception. System.IO.DirectoryNotFoundException: /nix/store/xrmaqrhii0rglf87jlpavgskydiglm2r-lubelogger-1.2.1/lib/lubelog/
```

```
$ ls /nix/store/xrmaqrhii0rglf87jlpavgskydiglm2r-lubelogger-1.2.1/lib/
lubelogger
```

```suggestion
    "--set DOTNET_CONTENTROOT ${placeholder "out"}/lib/lubelogger"
```
