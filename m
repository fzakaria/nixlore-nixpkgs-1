From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Mon, 15 Apr 2024 14:43:31 +0000
Message-ID: <286134.c2057034042@nixpkgs.nixlore.dev>
In-Reply-To: <286134@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#issuecomment-2057034042
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, that would be great if possible. However I've seen some pretty crazy shit in msbuild projects (mostly sdk/runtime related ones to be fair) where nuget is called from custom targets in order to restore specific packages, etc.

In that extreme case, then people would have to manually list the deps with us providing some kind of fallback for it (maybe load from a directory or something).
It'd indeed be something we have to think of. Maybe initially doing a restore to different directories for each RID would be the best option. Or maybe using the nuget lockfile option to create a different lockfile per RID.

> So that means we need to build `Microsoft.NETCore.App.Runtime.win-x64` et al from source on all nix platforms. I'll give the cross build another try at some point.

Yeah, it'd be a rather big build but we could maybe provide an input flag to the derivation so that people can `override` it to not get such a big closure size (and for internal nixpkgs usage).
