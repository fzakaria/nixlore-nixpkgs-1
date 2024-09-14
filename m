From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove environment.noXlibs
Date: Sat, 14 Sep 2024 05:07:14 +0000
Message-ID: <341717.c2350839585@nixpkgs.nixlore.dev>
In-Reply-To: <341717@nixpkgs.nixlore.dev>
References: <341717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341717#issuecomment-2350839585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The option name is a poor description of what it does: it can't completely remove X11 libraries from the system, since many packages include them without flags to disable them (and even if they did, it would be a game of whack-a-mole trying to ensure the overlay included all of them). And it goes beyond removing X11 in some cases, disabling other graphics-related functionality like Wayland, Vulkan, and CUPS.

This gave me a very good idea someone else should already had have: we are not tied to that name and we can just change it but instead of using mkRenamedOption we use mkRemovedOption and tell people about the implications and if they still want to use it and then they can make a decision for themselves.

I am going to come to with a new name and purpose a PR with that idea.

> The functionality this module provides could just as easily be provided out-of-tree, either in its own repo/flake

The module code itself could very easily live out of tree but that's not even half of the story. It needs to match the pkgs being used and many PRs targeting noXlibs acompany a change in a package which must be merged in the same PR. Doing that out of tree will make this a big chore and probably so hard to maintain that it wouldn't exist for long.

Also would that solve the problem?
Do people always list all their additional flakes that they are using? Would they mention this more likely then the enabled option?

I personally think that foremost less people would use the module because it is more inconvenient to use and would probably be more often broken because of the harder maintenance.

> just copied into individual system configs.

That would just duplicate effort, time and not utilize the best part about NixOS: sharing configs

> Having it in the tree makes users think it's more supported than it is and makes debugging its breakage become the responsibility of NixOS contributors. That's true of anything in nixpkgs, but because of that, we weigh the benefits of the options we provide against those costs. I firmly feel that environment.noXlibs being in nixpkgs does not give benefits to justify its cost.

There are is another module in NixOS that following this would also need to be removed: the hardened profile

Just enabling it has a good chance to just break the software you are using. Also the hardened kernel it uses is known to be incompatible with many kernel modules especially out of tree.

Also we support many platforms where a wast majority of packages are broken like wasi or freebsd. I don't want to have precedence of removing things people want to keep and are actively maintaining.

> In terms of considering alternatives, I don't think this is a problem that can be solved by documentation. It's too easy to skip over and not read it.

That's not an argument. If we go by this we would need to remove features like immutable users, dbus-broker, the new /etc mount or long running experiments like systemd stage 1 initrd, too. Those modules expose options which can break your system and break things in subtle ways especially if people mindlessly enable them without beforehand reading even the options description. How should we help those users?

> Users will still find the option in other existing configs and cargo-cult it without realising what it actually does. The most practical option to ease the burden imposed by it is to remove it.

They can also just copy overlays which can cause the same and with your above suggestion to copy them into people personal configs and sharing them, I am afraid to tell you but I imagine this then happening more often then less.

-----

> This option is causing quite a bit of avoidable problems, and rarely what people actually want.

Then we need to match up the documentation around it to tell people what it does and what doesn't.

-----

But this reminded me of two modules which should really be removed because they are broken and don't work as expected: ~~onlyoffice~~ someone created a fix PR for that 2 weeks ago and didn't ping me, nice and ~~changedetection-io~~ got adopted

I am going to create PRs for that if I don't forget.

Also to name another example of an option that causes quite a lot of issues lately: autologin in SDDM and none working things like kwallet.
