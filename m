From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Sat, 09 Mar 2024 15:25:49 +0000
Message-ID: <286134.c1986885367@nixpkgs.nixlore.dev>
In-Reply-To: <286134@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#issuecomment-1986885367
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'd like to take a different approach to this and not do top level attributes by version (e.g. `dotnetPackages_8`).  That would mean either using `dotnetCorePackages` or `dotnetPackages`.  I think long-term it would be nice to combine `dotnetCorePackages` into `dotnetPackages` regardless.

I'd still like to have one attribute that represents the "dotnet distribution".  I'm not sure exactly what to call this, but I mean the SDK and corresponding runtime, aspnetcore and all the various other packages that are covered in https://learn.microsoft.com/en-us/dotnet/core/distribution-packaging.  I'm thinking `dotnet_[version][-bin].[sdk|runtime|aspnetcore]`.  This is how the source-built packages are currently named.

Combining multiple sdk/runtime versions into one tree is something that's supported upstream, so I think it makes sense to have support for that outside of the versioned attributes. (e.g. `dotnetCorePackages.combinePackages`).

When I get a chance I'll update this PR to match what I'm proposing.
