From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luanti: null context when constructing CivetServer
Date: Sat, 19 Apr 2025 22:45:29 +0000
Message-ID: <383670.c2816893255@nixpkgs.nixlore.dev>
In-Reply-To: <383670@nixpkgs.nixlore.dev>
References: <383670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383670#issuecomment-2816893255
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahaha, thanks for the comprehensive review! Maybe I was a little harsh on nixos modules,
You are right about nginx, i ended up going another way at the time, maybe it was better that the module dissuaded me from running multiple instances.
For minecraft I have used the module from [this flake](https://github.com/Infinidoge/nix-minecraft) witch does have support for multiple instances, witch I think makes sense, the one in nixpkgs seems a little antiquated (it literally has a `declarative` option, witch doesn't make sense to me, wouldn't it check for if options were set itself instead of requiring the user to set `declarative` to true or false manually?)

In the case of minetest/luanti I also think it would make sense to allow several instances. 
Also I noticed it is creating a new user to run the minetest server, but according to the comment [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/ids.nix) we should be using the DynamicUser option in the systemd service instead

@06kellyjac If I made a PR to add support for multiple instances in minetest/luanti server module do you think it could be accepted? However it would probably go with a change to the build of minetest to have `ENABLE_PROMETHEUS` always set to false. Otherwise users setting multiple instances would get this problem. Or I could try to get your suggested option `prometheus_listener_address` to work, but then we'd probably have to ask the users to set that port for each instance as well. I think I would prefer keeping `ENABLE_PROMETHEUS` set to false in the build as it is also the default in the official build process of luanti.

I also have scraped together in my side something to make it possible to download mods with the module as well, given the link to the mod's repository, witch I could revise and try to add in the PR (or would that have to be several PRs?)
