From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Sun, 08 Sep 2024 21:56:04 +0000
Message-ID: <336824.c2336836879@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#issuecomment-2336836879
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My first thought is that if we want fuzzy versions, this should be up to the package to declare. Replacing nuget x.y.z with source-built x.y.z should usually be fine, but doing fuzzy matching like x.y.* could be more likely to introduce unexpected issues?

Well a dependency like this from nexusmods-app:
```
<PackageVersion Include="Avalonia" Version="11.0.10" />
```
Really means `>= 11.0.10`, so if only `11.0.11` (or `12.0.0` for that matter) exists, it will use it without complaining.

NuGet calls normal semver dependencies 'floating versions'.  If those were more widely used (for example nexusmods-app could probably use `11.0.*` or `11.*`), then this would be more intuitive IMO.
