From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Fri, 06 Sep 2024 18:00:04 +0000
Message-ID: <339953.rc1747522038@nixpkgs.nixlore.dev>
In-Reply-To: <339953.rc1747496713@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev> <339953.rc1747496713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#discussion_r1747522038
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md

I don't think I'd like to encourage it to be used outside of nixpkgs just yet.  I'd sort of like to get rid of the old mono-based .net stuff:

```
  buildDotnetPackage = callPackage ../build-support/dotnet/build-dotnet-package { };
  fetchNuGet = callPackage ../build-support/dotnet/fetchnuget { };
  dotnetbuildhelpers = callPackage ../build-support/dotnet/dotnetbuildhelpers { };
```

In which case `fetchNuGet` might be a better name for it.

The deps files are all written with `fetchNuGet`, so in this change it's calling them with `fetchNuGet = fetchNupkg`, which could be confusing if you're trying to figure out what a deps file is doing.  I'd rather not break compatibility with deps files, so I'm not really sure how to get out of this mess.

We could call it `dotnetCorePackages.fetchNuGet`, but I was worried that it would be even more confusing while as `fetchNuGet` is still there.

We could:

- strip out the mono stuff altogether
- move the mono stuff into an attribute set (`dotnetFrameworkPackages` or something), and alias into the old names

Both of those seem like more than I'd want to do in this PR.  Maybe there's another option.
