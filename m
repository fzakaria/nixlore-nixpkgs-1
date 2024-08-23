From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiseunpacker: init at 1.3.3
Date: Fri, 23 Aug 2024 05:41:20 +0000
Message-ID: <336611.rc1728393979@nixpkgs.nixlore.dev>
In-Reply-To: <336611.rc1727745127@nixpkgs.nixlore.dev>
References: <336611@nixpkgs.nixlore.dev> <336611.rc1727745127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336611#discussion_r1728393979
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -52,7 +52,26 @@ lib.makeOverridable(
> [...]
> +              done
> +            }
> +
> +            traverseRename
> +          '';
>            installPhase = ''
> +            runHook preInstall
> +

If I drop this change and rebuild I get:
```
CSC : error CS0006: Metadata file '/nix/store/c6728sp915jhl489f9k91jxhvcabh1sc-WiseUnpacker-1.3.3-nuget-deps/share/nuget/packages/system.valuetuple/4.5.0/ref/portable-net40+sl4+win8+wp8/System.ValueTuple.dll' could not be found [/build/source/WiseUnpacker/WiseUnpacker.csproj::TargetFramework=net40]
CSC : error CS0006: Metadata file '/nix/store/c6728sp915jhl489f9k91jxhvcabh1sc-WiseUnpacker-1.3.3-nuget-deps/share/nuget/packages/system.valuetuple/4.5.0/ref/portable-net40+sl4+win8+wp8/System.ValueTuple.dll' could not be found [/build/source/WiseUnpacker/WiseUnpacker.csproj::TargetFramework=net452]
```

When I look in the folder the right path shows up it's just URL encoded:
```
$ ls -l /nix/store/c6728sp915jhl489f9k91jxhvcabh1sc-WiseUnpacker-1.3.3-nuget-deps/share/nuget/packages/system.valuetuple/4.5.0/ref/
total 48
dr-xr-xr-x 2 root root 4096 Jan  1  1970 MonoAndroid10
dr-xr-xr-x 2 root root 4096 Jan  1  1970 MonoTouch10
dr-xr-xr-x 2 root root 4096 Jan  1  1970 net461
dr-xr-xr-x 2 root root 4096 Jan  1  1970 net47
dr-xr-xr-x 2 root root 4096 Jan  1  1970 netcoreapp2.0
dr-xr-xr-x 2 root root 4096 Jan  1  1970 netstandard2.0
dr-xr-xr-x 2 root root 4096 Jan  1  1970 portable-net40%2Bsl4%2Bwin8%2Bwp8
dr-xr-xr-x 2 root root 4096 Jan  1  1970 uap10.0.16299
dr-xr-xr-x 2 root root 4096 Jan  1  1970 xamarinios10
dr-xr-xr-x 2 root root 4096 Jan  1  1970 xamarinmac20
dr-xr-xr-x 2 root root 4096 Jan  1  1970 xamarintvos10
dr-xr-xr-x 2 root root 4096 Jan  1  1970 xamarinwatchos10
```
