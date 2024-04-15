From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Mon, 15 Apr 2024 13:24:14 +0000
Message-ID: <286134.c2056848569@nixpkgs.nixlore.dev>
In-Reply-To: <286134@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#issuecomment-2056848569
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we filter the deps by RID, wouldn't that mean that we'd have a different deps.nix per RID?
> How would we detect for which RID a given package is?
> Wouldn't that require a modification or even a rewrite of nuget-to-nix?

I'm not sure `nuget-to-nix` could handle it on its own, since it just looks at a directory full of packages. 

I think what we'd want to do is clear the package dir and run `nuget-to-nix` for each RID, then combine the results into a single `deps.nix`.  You could imagine this file having a (optional?) target RID parameter.

Is it worth the trouble?  I don't know.  Maybe there's a fundamentally better way of doing all this that doesn't involve looking at what got downloaded during a restore.

> Is fetch-deps really the only thing we have to worry about? What about command line cross builds?

I guess that depends on how we want to handle cross-builds.  Currently you can do a cross build with a binary sdk, even though the binary sdk is `buildPlatform == hostPlatform`.  This is because `dotnetCorePackages.sdk_8_0.packages` has packages for all sorts of targets, including windows.

For example: `Microsoft.NETCore.App.Runtime.win-x64`, `Microsoft.NETCore.App.Host.win-x64`

Do we want all SDKs to support cross targeting to all RIDs like the binary ones do?
