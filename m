From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sonarr: upgrade to dotnet 8 and 4.0.11.2680 -> 4.0.12.2823
Date: Fri, 07 Feb 2025 19:37:37 +0000
Message-ID: <380045.rc1947087940@nixpkgs.nixlore.dev>
In-Reply-To: <380045.patch.e16a609fa71d@nixpkgs.nixlore.dev>
References: <380045@nixpkgs.nixlore.dev> <380045.patch.e16a609fa71d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380045#discussion_r1947087940
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonarr/package.nix b/pkgs/by-name/so/sonarr/package.nix
> @@ -129,10 +150,11 @@ buildDotnetModule {
>        # makes real HTTP requests
>        "FullyQualifiedName!~NzbDrone.Core.Test.TvTests.RefreshEpisodeServiceFixture"
>        "FullyQualifiedName!~NzbDrone.Core.Test.UpdateTests.UpdatePackageProviderFixture"
> -
> +    ] ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [

```suggestion
    ] ++ lib.optionals stdenvNoCC.buildPlatform.isDarwin [
```

IIRC these tests fail when run on macOS, not when building for macOS.
