From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Mon, 11 Mar 2024 20:23:01 +0000
Message-ID: <286134.c1989370782@nixpkgs.nixlore.dev>
In-Reply-To: <286134@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#issuecomment-1989370782
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did another pass on this.  It evaluates, but some things probably don't build correctly.

- I added top-level attributes for `dotnet_6/7/8/9[-bin]`.

- I added `withExtraSDKs` as suggested by @GGG-KILLER.  This covers most of the existing uses of `combinePackages`.

I think this looks pretty clean from the POV of a package using it.  For example:

```
{ dotnet_8, dotnet_6 }:
let
  dotnet = dotnet_8.withExtraSDKs [ dotnet_6.sdk ];

in dotnet.buildDotnetModule rec {
```
