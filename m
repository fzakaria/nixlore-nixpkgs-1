From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Sun, 08 Sep 2024 15:59:53 +0000
Message-ID: <336824.c2336736256@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#issuecomment-2336736256
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been doing some more work on the source-built avalonia, and I'm trying to figure out the best way to consume it in other packages.

Say we add the package `avalonia`, and try to keep it up to date.  That means we'd have avalonia `11.1.3` in nixpkgs.  We can add it as a dependency, and if the dependent package is looking for that exact version, it will use it.  If it's looking for e.g. `11.0.10`, it won't be used.  This is because of:

https://learn.microsoft.com/en-us/nuget/concepts/dependency-resolution#lowest-applicable-version

I can think of a couple of ways of approaching this.

1. use `packageSourceMapping` to map these packages to the `_nix` source, which will make them the only available versions in the build.

2. patch the dependent projects to use the correct version, or possibly floating versions?

I've implemented (1), and it's promising, but you can't map by version (https://github.com/NuGet/Home/issues/13351), so you can't really have a mix of versions from nuget.org and nixpkgs for a specific package.  It also complicates things because turning on `packageSourceMapping` requires all sources in the project to use it (so we have to do a bunch more `nuget.config` patching).

(2) is more work per-package, and if you use floating versions, your source-built dependency can be overridden in `fetch-deps` when a newer version is released on nuget.org.

Anyone have any thoughts/ideas?  @GGG-KILLER @js6pak @MattSturgeon maybe?
