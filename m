From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Sat, 07 Sep 2024 03:25:56 +0000
Message-ID: <339953.c2335021729@nixpkgs.nixlore.dev>
In-Reply-To: <339953@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#issuecomment-2335021729
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone have any thoughts on casing of `Nuget` vs `NuGet`?  There's a bit of a mix already with e.g. `mkNugetDeps`, `fetchNuGet`, `nugetDeps`, etc.

From VMR :)

```
➜  dotnet git:(aecea31ead) g ls-files | grep NuGet | wc -l
4427
➜  dotnet git:(aecea31ead) g ls-files | grep Nuget | wc -l
226
➜  dotnet git:(aecea31ead) g ls-files | grep nuget | wc -l
5434
➜  dotnet git:(aecea31ead) g ls-files | grep nuGet | wc -l
0
```

A variable starting with `nuGet` looks especially stupid to me, but the official name seems to have a big G.

Maybe we try to stick with `NuGet` and `nuget`, but NOT `Nuget` or `nuGet` (i.e. treat it as one word, but capitalise the N and G together)?

I've added some `Nuget` things recently, and I'm having some regret.  It looks like the only thing in this PR is `createInstallableNugetSource`, but that's unlikely to be used in packages, so I probably won't go back and fix it right now.
