From: "BrainWart" <BrainWart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: add packages.lock.json support
Date: Mon, 23 Sep 2024 01:44:50 +0000
Message-ID: <342670.c2367101751@nixpkgs.nixlore.dev>
In-Reply-To: <342670@nixpkgs.nixlore.dev>
References: <342670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342670#issuecomment-2367101751
X-GitHub-Login: BrainWart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > My thoughts for the next steps are to look up the nuget configs and build urls for each source in the same order they're defined.
> 
> I don't really have a good answer for this, but a couple of observations:
> 
> - `nuget-to-nix` looks at all the sources in the root nuget.config, but only the root one, and picks the first source containing a package.  nuget actually records which source a package was downloaded from, but it's non-deterministic, and multiple sources can contain a given package.  Similar to `nuget-to-nix`, I think we'd have to figure out which sources actually contain the package.
> 
> - there are some oddities like:
> 
> ```
>           # from RestoreAdditionalProjectSources, which isn't supported by nuget-to-nix
>           dotnet nuget add source https://pkgs.dev.azure.com/dnceng/public/_packaging/dotnet8-transport/nuget/v3/index.json
> ```
> 
> in this case we're adding it in `postPatch`, so after that it should be found if you get sources from nuget.config afterward.
> 
> > Could we put the package's store location in the sources? I'm not sure how that could be included in the build from fresh.
> 
> I'm not sure if I understand correctly, but we do put the nixpkgs dependencies in the root nuget.config.  Unfortunately it doesn't look like the lock file has any information about sources used, so even if you regenerated it, you'd still have to do exactly what `nuget-to-nix` does.

With looking at the `nuget.config` for the sources, I intended to have fetchurl pull the desired nuget package from the first source which has the package. I have not seen `RestoreAdditionalProjectSources` before. It could be grabbed using a similar or modifying the script pulling the lock files. I'll see if I can get part of this made up in the next week or so to see if my thought is viable and to make what I'm trying to say clear.

> > I'm not sure what you mean here. Are runtime dependencies not copied to the build folder and included by default in .NET?
> 
> I was thinking stuff that's implicitly referenced by the SDK like:
> 
> ```
> pkgs/tools/security/certdump/deps.nix
> 11:  (fetchNuGet { pname = "Microsoft.NETCore.App.Host.linux-arm64"; version = "5.0.17"; sha256 = "07v7vyqm556xr1ypkazfp6gh6drgf20zkwbhkpja8bwdcr6lphbb"; })
> 12:  (fetchNuGet { pname = "Microsoft.NETCore.App.Host.linux-x64"; version = "5.0.17"; sha256 = "1lc2jhr4ikffi5ylyf8f6ya6k0hdj0wp1l0017grrwd4m5ajj4vv"; })
> 13:  (fetchNuGet { pname = "Microsoft.NETCore.App.Host.osx-x64"; version = "5.0.17"; sha256 = "02g5w41ivrw3n6cy3l3ixhcl8bw1fsv4bzs2m34k9h5fqmliaf3c"; })
> 14:  (fetchNuGet { pname = "Microsoft.NETCore.App.Ref"; version = "5.0.0"; sha256 = "1p62khf9zk23lh91lvz7plv3g1nzmm3b5szqrcm6mb8w3sjk03wi"; })
> 15:  (fetchNuGet { pname = "Microsoft.NETCore.App.Runtime.linux-arm64"; version = "5.0.17"; sha256 = "16whaq82pj6fqa0vam3a0va9ly843aa1z12hza040vn6252kk9fq"; })
> 16:  (fetchNuGet { pname = "Microsoft.NETCore.App.Runtime.linux-x64"; version = "5.0.17"; sha256 = "0jgcfs3jc98jfyaaamssznckbpnaygplk8pjsp6dswpansz5bnnq"; })
> 17:  (fetchNuGet { pname = "Microsoft.NETCore.App.Runtime.osx-x64"; version = "5.0.17"; sha256 = "1ph5kx18syinp8bpzw80bgq3njl65gwzws727xcmxnysgm7snmjp"; })
> ```
> 
> Does the lock file only include things from `PackageReference`?

From my understanding, the packages.lock.json is only for downloaded packages. Are those dependencies not included with the runtime selected? I'll be looking more at this the coming week.

> I'm not against adding lockfile support, but I'm starting to think it might not be a suitable tool for packages in nixpkgs.  It's not uncommon for packages to be modified by patching and setting msbuild properties.  We also might only build one of multiple configurations.  These things could add or remove dependencies vs. what's in the lockfile.

This is true. The packages.lock.json may not include the correct dependencies for the project. I would say that the current process could be used to package an app while fixes are made upstream to correctly generate lock files for the different supported build configurations. Beyond that, a patch file could change the packages.lock.json file to have the contents needed for the build.

It's not a perfect solution, but I find and figured this may be more familiar to other dotnet developers like myself.
