From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luanti: null context when constructing CivetServer
Date: Sun, 20 Apr 2025 09:32:50 +0000
Message-ID: <383670.c2817085347@nixpkgs.nixlore.dev>
In-Reply-To: <383670@nixpkgs.nixlore.dev>
References: <383670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383670#issuecomment-2817085347
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thanks for the comprehensive review!

No problem at all 🙂 I was happy to take a look and some good points were raised.

> we should be using the `DynamicUser` option in the systemd service instead

It'd be good if you can experiment with enabling `DynamicUser`. Some programs do strongly rely upon having a system wide permanent user but if we can do without one `DynamicUser` is preferred yes

> the one in nixpkgs seems a little antiquated (it literally has a declarative option, witch doesn't make sense to me, wouldn't it check for if options were set itself instead of requiring the user to set declarative to true or false manually?)

At first glance that does seem a bit redundant. I could see this being done if there were default values in the exposed module settings meaning they couldn't check the settings were just `{}` but it looks like that is all empty.

> If I made a PR to add support for multiple instances in minetest/luanti server module do you think it could be accepted?

Yeah I could see it being accepted. Worst case, after review we'd have a very polished alternative module you could put in a separate repo as a flake (and non-flake module) like the `nix-minecraft` one you linked.

> However it would probably go with a change to the build of minetest to have ENABLE_PROMETHEUS always set to false.

I like prometheus metrics but if upstream don't have it enabled in the default releases we should probably match that by default. My guess is most people don't use it and people who would are advanced to do an override if we put an `enablePrometheus ? false,` param on the build.
(I probably wouldn't add a `-prometheus` or `-full` pre-built version of every package since `luanti` already has base `-client` and `-server`)
This would avoid the footgun of not knowing about the port if running multiple instances or if something else already holds the port.

> I also have scraped together in my side something to make it possible to download mods with the module as well, given the link to the mod's repository, witch I could revise and try to add in the PR (or would that have to be several PRs?)

That sounds very interesting but I'd expect that to be a topic of heavy discussion and have security consequences so best to come in it's own PR.
