From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Wed, 17 Jul 2024 18:48:53 +0000
Message-ID: <327651.c2234017478@nixpkgs.nixlore.dev>
In-Reply-To: <327651@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#issuecomment-2234017478
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, more or less. It's just that `NUGET_FALLBACK_PACKAGES` only supports a single dir.

It actually [supports multiple](https://github.com/NuGet/Home/wiki/%5BSpec%5D-Fallback-package-folders#environment-variable), but they need to be separated by semicolons:

> The value must contain the full path or paths to the fallback package folders. Multiple paths may be included by setting the value to a `;` delimited list.


> Currently `nuget-to-nix` has to search through one package dir with a mix of built and downloaded packages, so in theory it would simplify that.

How so? I thought it only searched through stuff that `dotnet restore` pulled, so if there's any dependencies on csprojs or nix-built stuff then there wouldn't be any `.nupkg`s there for it to find.

> One thing I'm not sure of, and was going to test, is if we can do something like put empty files in place of the .nupkg files. If it's only using the source to determine which versions are available, maybe that'll work?
> 
> Another crazier option might be to make a fake http source using a daemon?

I've asked a question in the .NET Discord to the nuget folks about it, will report back if I get anything, but I think we *could* get away with putting in a `.nupkg` with just the `.nuspec` inside. It needs testing though.

The fake HTTP daemon wouldn't work because it'd still try to download `.nupkg`s from the daemon so it'd be the same as using a directory as a source.
