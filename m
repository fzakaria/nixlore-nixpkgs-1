From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: add packages.lock.json support
Date: Sun, 22 Sep 2024 22:40:05 +0000
Message-ID: <342670.c2366998503@nixpkgs.nixlore.dev>
In-Reply-To: <342670@nixpkgs.nixlore.dev>
References: <342670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342670#issuecomment-2366998503
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few things I'm worried about:

- the hard-coded nuget.org thing
- losing the ability to provide packages from nixpkgs
- pulling in packages don't actually need
- missing packages we do need (e.g. `dotnet tool restore`?)

I also noticed that the lockfiles don't seem to include any runtime packages.  Usually those are covered by `dotnet-sdk.packages`, but there are quite a few things in nixpkgs that still have explicit references to them, likely because of versioning weirdness.

Also, are we doing anything with the framework/RID information in the lockfiles, like:

```
    "net8.0/linux-musl-x64": {
```
?

I'd like to get per-RID dependencies working at some point in `nugetDeps`, and maybe this is a good prototype for it.
