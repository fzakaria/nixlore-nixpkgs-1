From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vrcadvert: .NET 6 -> .NET 8
Date: Wed, 18 Dec 2024 09:54:07 +0000
Message-ID: <365007.rc1889947867@nixpkgs.nixlore.dev>
In-Reply-To: <365007.rc1887002168@nixpkgs.nixlore.dev>
References: <365007@nixpkgs.nixlore.dev> <365007.rc1887002168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365007#discussion_r1889947867
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vr/vrcadvert/deps.nix b/pkgs/by-name/vr/vrcadvert/deps.nix
> @@ -8,11 +8,81 @@
> [...]
> +  })
> +  (fetchNuGet {
> +    pname = "Microsoft.AspNetCore.App.Runtime.linux-arm64";
> +    version = "6.0.36";
> +    hash = "sha256-JQULJyF0ivLoUU1JaFfK/HHg+/qzpN7V2RR2Cc+WlQ4=";
> +  })
> +  (fetchNuGet {
> +    pname = "Microsoft.AspNetCore.App.Runtime.linux-x64";

> It looks like got rid of AspNetCore, but not NETCore?
> 
> I wonder if you need something like `-p:RuntimeFrameworkVersion=${dotnet-runtime.version}`?

You're right, there's still .NETCore 6 deps. Using that `dotnetFlags` makes `fetch-deps` fail:

```
/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Runtime.osx-x64 with version (= 8.0.404) [/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.sln]
/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.csproj : error NU1102:   - Found 177 version(s) in nuget [ Nearest version: 9.0.0-preview.1.24080.9 ] [/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.sln]
/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 8.0.11 ] [/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.sln]
/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.csproj : error NU1102: Unable to find package Microsoft.AspNetCore.App.Runtime.osx-x64 with version (= 8.0.404) [/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.sln]
/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.csproj : error NU1102:   - Found 177 version(s) in nuget [ Nearest version: 9.0.0-preview.1.24081.5 ] [/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.sln]
/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 8.0.11 ] [/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.sln]
/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.linux-x64 with version (= 8.0.404) [/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.sln]
/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.csproj : error NU1102:   - Found 179 version(s) in nuget [ Nearest version: 9.0.0-preview.1.24080.9 ] [/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.sln]
/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 8.0.11 ] [/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.sln]
/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.csproj : error NU1102: Unable to find package Microsoft.NETCore.App.Host.osx-x64 with version (= 8.0.404) [/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.sln]
/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.csproj : error NU1102:   - Found 179 version(s) in nuget [ Nearest version: 9.0.0-preview.1.24080.9 ] [/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.sln]
/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.csproj : error NU1102:   - Found 1 version(s) in _nix [ Nearest version: 8.0.11 ] [/tmp/fetch-deps-vrcadvert-1.0.0.4uT76P/source/VrcAdvert.sln]
```

But with the version from the error message it works, I'm not sure where are these versions are coming from, but pinning to an exact minor version doesn't seem that good of an idea: `dotnetFlags = [ "-p:RuntimeFrameworkVersion=8.0.11" ];`

Should we leave the .NETCore 6 deps in as before, pin the runtime framework to a specific minor version or do you have another idea?
