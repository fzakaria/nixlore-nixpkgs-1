From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Wed, 17 Jul 2024 18:34:43 +0000
Message-ID: <327651.c2233994009@nixpkgs.nixlore.dev>
In-Reply-To: <327651@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#issuecomment-2233994009
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll do some more testing around this. What's in here right now might not be required for all packages. We could possibly allow multiple options (best first):
> 
> 1. add all dependency package dirs to `fallbackPackageFolders` in nuget.config
> 2. create `NUGET_FALLBACK_PACKAGES` with symlinks to dependencies
> 3. create `NUGET_PACKAGES` with symlinks to dependencies
> 4. do (3) and also add a package source with all the dependencies .nupkgs (pretty much what this PR currently does)

I might be mistaken, but 1 and 2 seem to be the same in practice? They do seem like the best option considering that it's immutable and `dotnet restore` won't try to modify them, but considering we don't want any networking at all in `dotnet restore` and already have all the dependencies listed and downloaded, I don't see much of a difference between 1, 2 and 3 as in theory none of them would modify the source dir.

Given that most projects don't have lockfiles at all, I don't think we'll be able to get rid of overriding the source with a directory full of nupkgs as it'll try to use online sources instead if we don't do it.

For now I think the most realistic path would be to proceed with 4 as it works on projects without lockfiles and maybe look into requiring lockfiles for projects or something similar so that we can get rid of the directory full of `.nupkg`s entirely.
