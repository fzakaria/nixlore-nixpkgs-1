From: "BrainWart" <BrainWart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: add packages.lock.json support
Date: Thu, 19 Sep 2024 20:12:10 +0000
Message-ID: <342670.c2362090086@nixpkgs.nixlore.dev>
In-Reply-To: <342670@nixpkgs.nixlore.dev>
References: <342670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342670#issuecomment-2362090086
X-GitHub-Login: BrainWart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, my bad, my confusion was about per-TFM dependencies, those are not supported by the lockfile.
> Maybe we can use this for packages that don't have those then

I don't know of any upstream doing this, but one could combine `NuGetLockFilePath` and `TargetFramework` to generate multiple lock files, one per target framework. At that point, the nix package could convert the host system to a TFM and pick the correct lock file.
```xml
<PropertyGroup Condition=" '$(TargetFramework)' != '' ">
  <NuGetLockFilePath>package.$(TargetFramework).lock.json</NuGetLockFilePath>
</PropertyGroup>
```
