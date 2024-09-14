From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove environment.noXlibs
Date: Sat, 14 Sep 2024 11:20:02 +0000
Message-ID: <341717.c2350957107@nixpkgs.nixlore.dev>
In-Reply-To: <341717@nixpkgs.nixlore.dev>
References: <341717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341717#issuecomment-2350957107
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I guess we should get his approval since he went through the trouble to take ownership of it. :)

This PR came after a very long discussion on Matrix involving Sandro where the problems of the module and the burden it causes on users, people giving support, and maintainers for the benefit of few were discussed, unfortunately to no productive end :(

> This gave me a very good idea someone else should already had have: we are not tied to that name and we can just change it but instead of using mkRenamedOption we use mkRemovedOption and tell people about the implications and if they still want to use it and then they can make a decision for themselves.

A different name and lots of warnings in the description may help, but I don’t think they will get to the root of the problem.

`noXlibs` reminds me of the removed `gnu` module: it seems to express a preference that many people might have, but when you actually dig in to what it actually does and what the consequences are, it ends up being a preference that is likely actually shared by very few among those who truly understand it. For things like this that involve many trade‐offs and inevitably end up prioritizing the wishes of the very few people who maintain them, I am not sure there is a good name that can justify keeping them in‐tree. In response to people saying that `noXlibs` is basically broken on Matrix, and discussion of several recent times it had broken people’s systems, you said “At least for the things I use it for it works”. But if we end up with an accurate name like `environment.causeMassRebuildsByRemovingDesktopDependenciesFromSomeThingsSandroUses` the absurdity of it being in the tree becomes clear…

> The module code itself could very easily live out of tree but that's not even half of the story. It needs to match the pkgs being used and many PRs targeting noXlibs acompany a change in a package which must be merged in the same PR. Doing that out of tree will make this a big chore and probably so hard to maintain that it wouldn't exist for long.

Since those PRs all need review and package maintainers could have issues with or even block them, it seems like to achieve the desired end of the module it is already necessary for you to have local patches to the module and packages while waiting on a merge. (The alternative – that package maintainers are required to accept fixes and flags for `noXlibs`, it acting as “leverage to get in new options for packages” as you mentioned on Matrix – just increases the burden it places on other maintainers.)

Having to overlay, patch, or include things in your Nixpkgs fork locally while waiting on PR review is a normal part of advanced NixOS usage, especially if you don’t have commit access. This argument only really works if you are self‐merging these PRs without review. I don’t think being out‐of‐tree would have a significant effect on this; everyone’s configuration depends on Nixpkgs changes to some extent.

> Also would that solve the problem? Do people always list all their additional flakes that they are using? Would they mention this more likely then the enabled option?
> 
> I personally think that foremost less people would use the module because it is more inconvenient to use and would probably be more often broken because of the harder maintenance.

Fewer people using it is part of the goal here: most people who think they want `noXlibs` turn out to actually not want it, and the trade‐offs it actually makes in practice are sufficiently niche that it is a massive footgun. It’s also a lot easier to put effective warnings on something that is out‐of‐tree rather than directly discoverable through search.nixos.org. You rejected the idea of eval‐time warnings for `noXlibs`, understandably, but we have few ways of effectively informing users about in‐tree things that are not blunt instruments, sadly.

> That would just duplicate effort, time and not utilize the best part about NixOS: sharing configs

Not everyone’s modules and configurations are in NixOS. That’s unsustainable. Things have to pass a threshold of non‐shooting‐self‐in‐foot usefulness to be in the tree, and those have to be weighed against the burden they place on the rest of the project in terms of maintenance and support. I realize it’s convenient for you to have it in‐tree because you’re a committer, but you can surely understand that this isn’t an adequate rebuttal to arguments about how niche the thing it actually does in practice is, and the burdens that having it in the tree places on others.

> There are is another module in NixOS that following this would also need to be removed: the hardened profile
> 
> Just enabling it has a good chance to just break the software you are using. Also the hardened kernel it uses is known to be incompatible with many kernel modules especially out of tree.

As one of the listed maintainers of the hardened profile, I think it would be reasonable to remove it in its current state. I have long intended to work on improving it, but it’s currently in a bad state for both compatibility and truly enhancing security. If I was actively participating in providing support for its users that would be one thing, but if it’s causing burden on those providing support, or maintainers of packages and modules, then let’s drop it, at least until I can give it the attention it deserves and ensure that support queries are being triaged effectively.

That said, I think that it’s much more obvious that hardening your system for security will break some things than the idea that disabling graphical support would cause a trillion rebuilds, some of which inevitably fail in confusing ways.

> Also we support many platforms where a wast majority of packages are broken like wasi or freebsd. I don't want to have precedence of removing things people want to keep and are actively maintaining.

Maintainership is not ownership and having a single person taking care of a niche module be a veto over a long list of enumerated harms would be toxic to the project’s health. While you might be taking care of the code side of things, nobody is really taking adequate responsibility for the support burden. https://github.com/NixOS/nixpkgs/issues/319102 and https://github.com/NixOS/nixpkgs/pull/319122 remained open for months without resolution.

---

Anyway, I don’t think the fact that people can break their systems with this option alone is reason to remove it. I think the fact that people can break their systems, that it expresses a set of preferences that most potential users find they don’t actually have when they run into what those preferences actually are, that the number of people who actually want what it expresses on reflection seems to be small (in the discussion we’ve so far been able to find maybe three enthusiastic users including you?), and that it imposes a burden on maintainers combined mean that it is causing more harm than good, as expressed at length by everyone who joined the discussion other than Sandro.

Honestly, though, bigger than my concerns about this specific module is that we, as a project, are simply unable to deal with situations where one person who benefits can block addressing things that are a burden on the rest of the project, in general. I don’t think that’s healthy or will lead to sustainable maintenance for the project. Oh well…
