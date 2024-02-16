From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lubelogger: init at 1.2.1
Date: Fri, 16 Feb 2024 14:04:32 +0000
Message-ID: <283610.rc1492507555@nixpkgs.nixlore.dev>
In-Reply-To: <283610.r1885234666@nixpkgs.nixlore.dev>
References: <283610@nixpkgs.nixlore.dev> <283610.r1885234666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283610#discussion_r1492507555
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lubelog/package.nix b/pkgs/by-name/lu/lubelog/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  makeWrapperArgs = [
> +    "--set DOTNET_CONTENTROOT ${placeholder "out"}/lib/lubelog"
> +  ];
> +
> +  executables = [ "CarCareTracker" ]; # This wraps "$out/lib/$pname/foo" to `$out/bin/foo`.
> +
> +  packNupkg = true; # This packs the project as "foo-0.1.nupkg" at `$out/share`.

Issues a warning:
```
/nix/store/1i9r9alwzyfflv6n5kpk9k1zacssm1hj-dotnet-sdk-8.0.101/sdk/8.0.101/Sdks/NuGet.Build.Tasks.Pack/build/NuGet.Build.Tasks.Pack.targets(203,6): warning : This project cannot be packaged because packaging has been disabled. Add <IsPackable>true</IsPackable> to the project file to enable producing a package from this project. [/build/source/CarCareTracker.csproj]
```
…and doesn't produce anything in `$out/share`.
```suggestion
```
