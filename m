From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zitadel: 2.58.3 -> 2.71.1
Date: Thu, 13 Mar 2025 09:09:36 +0000
Message-ID: <388353.c2720514210@nixpkgs.nixlore.dev>
In-Reply-To: <388353@nixpkgs.nixlore.dev>
References: <388353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388353#issuecomment-2720514210
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since for some reason `buf generate` is version dependent

Which wouldn't be as much of an issue if we could somehow pull in the buf dependencies in nixpkgs to resolve them locally (without network connectivity), which'd potentially increase the number of hashes in here, but all of them would be source hashes, meaning a bump in buf would properly rebuild the dependants, and any upstream additions in sources would fail due to a lack of network connectivity but since any changes in the sources are associated with an upstream change we could as well write a *build.sh* script or whatever to update some hashes in a JSON file and pull from that directly in the nixpkgs build.
This sounds like a thing that should affect other packages as well, but I have only found *dart-sass* so far which is different in that it only pulls one plugin (vs. 3 deps here) which can be symlinked it seems (not sure about the deps).

I'll look into this when I have the spoons, in the meanwhile, if anyone could verify and merge #389310 that'd be cool.
