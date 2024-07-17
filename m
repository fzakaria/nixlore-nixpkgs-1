From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Wed, 17 Jul 2024 19:04:19 +0000
Message-ID: <327651.c2234042260@nixpkgs.nixlore.dev>
In-Reply-To: <327651@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#issuecomment-2234042260
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It actually [supports multiple](https://github.com/NuGet/Home/wiki/%5BSpec%5D-Fallback-package-folders#environment-variable), but they need to be separated by semicolons:

Ah yeah, I don't know why I thought that.  I swear I looked it up in the code before, but it's definitely splitting on `;`.

> How so? I thought it only searched through stuff that dotnet restore pulled, so if there's any dependencies on csprojs or nix-built stuff then there wouldn't be any .nupkgs there for it to find.

It searches `$NUGET_PACKAGES`, which includes all the things that have been symlinked from dependencies (sdk packages, etc).  It looks at `.nupkg.metadata`, which is empty in packages from the nix store.  Interestingly, (unlike `dotnet restore`) `dotnet tool restore` doesn't seem to fill in `.nupkg.metadata` with the source it used to download.

> The fake HTTP daemon wouldn't work because it'd still try to download .nupkgs from the daemon so it'd be the same as using a directory as a source.

I wasn't sure if it would actually download them or just enumerate the available versions.

> I think we could get away with putting in a .nupkg with just the .nuspec inside. It needs testing though.

This is a good idea to try.
