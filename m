From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Sat, 24 Aug 2024 08:48:09 +0000
Message-ID: <327982.c2308217517@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2308217517
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey I don't think it's possible to do `buildMachMozilla` as it contains it's own cli aka `surfer` to build and grab Firefox source and build it with patches applied using `npm` scripts. We have to patch some stuff with their surfer cli as their build proccess uses surfer to grab source of firefox, so this has to be a `buildNpmPackage` which also allows for the package to work on linux & darwin.
> 
> Also it doesn't include files needed to be a `buildMachMozilla` like take a look at `librewolf` and `floop` browser as an example it doesn't contain files like moz.config and etc.
> 
> So summary `buildMachMozzila` doesn't give stuff that we need for `zen-browser`.
> 
> I am trying to get a working on a version that hopefully should work both Darwin & Linux over [here](https://github.com/eveeifyeve/zen-browser).
> 
> also @dit7ya can you please provide the patch files?
> 
> ### Useful Links:
> #### Surfer CLI Github:
> * https://github.com/zen-browser/surfer/blob/main/src/commands/download/firefox.ts
> * https://github.com/zen-browser/surfer/blob/main/src/utils/version.ts
> * https://github.com/zen-browser/surfer/blob/main/src/utils/config.ts
> 
> #### Surfer CLI Source Code (NPM): https://www.npmjs.com/package/@zen-browser/surfer?activeTab=code
> * Look in dist/commands/download/firefox.js
> * Look in dist/utils/version.js

I mean you could do an mkdirevation and use pnpm which is what the project maintainers use.
