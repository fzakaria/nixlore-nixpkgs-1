From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: add required capabilities for wayland
Date: Sat, 07 Sep 2024 09:22:44 +0000
Message-ID: <339594.c2335130018@nixpkgs.nixlore.dev>
In-Reply-To: <339594@nixpkgs.nixlore.dev>
References: <339594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339594#issuecomment-2335130018
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> […] Also, regarding your PR -- IMO users installing espanso with `package = pkgs.espanso-wayland` should -- with documentation -- be opting into the wrapper by default. If espanso _cannot_ work on wayland without these capabilities, and we're not going to provide a service that runs as root by default, I think that choice should be enough for the rest to configure itself to be usable. What are your thoughts on simplifying some of your PR to make the module "just work" based on the user's choice of package?

I just did update #328890. It is now its own small module `programs.espanso.capdacoverride` that, if enabled (right now the default, but eventually it should default to disabled and be activated either manually or by the NixOS Espanso module) makes sure that everything works out of the box. To do so it creates the security wrapper and overlays `pkgs.espanso-wayland` with the capability-enabled version. I'm not sure whether automatic overlays by modules are a good idea, but at least makes sure that `pkgs.espanso-wayland` just works, no matter where it is used.

(BTW: I also just tested myself that running `espanso worker` directly does not pick up configuration changes, while that works flawlessly with #328890).


> > That's also why I still think the approach from #328890 requires probably lower maintenance of the NixOS module code (major concern for #328890) than the approach here.
> 
> Did you mean to put the same PR for both of those links? Assuming so -- that's interesting, I still worry that the complexity of that approach would make it far more difficult (for me! though perhaps not for you or hypothetical maintainers) to debug / maintain when something eventually goes wrong. Even if it isn't the ultimate cause of a bug, when a bug arises this code should be considered as part of the machinery that is under examination -- and I don't think I could do that well. I am reasonably comfortable with nix and rust, which is why I thought I could help on the respective teams, but I never learned the C family!
> 
> That said, your explanatory comments in the code are wonderful and give me a fighting chance at understanding the approach you've taken.

I absolutely get your reservation, and if you don't feel those changes are worth the hassle, that's fine :). If it helps, I'd be willing to maintain that part if wanted. BUT I should say that I have never written a single line of Rust code, so not sure how helpful I can be with issues related to Espanso internals.

But yes, I think it's lower maintenance (I meant PR #328890 in both cases). I think it is pretty orthogonal to any changes to the espanso package and module. I cannot see many upstream changes that would cause hiccups with the wrapper; the most likely breaking change would be that Espanso no longer uses the libc-based fork, but then the wrapper just behaves as the original. Also, one can easily disable the wrapper completely via `programs.espanso.capdacoverride.enable = false`; with this, there is actually no difference at all to the status quo (so one can easily check whether the wrapper is causing problems or not).

Note that the way #328890 is implemented now does neither touch the Espanso package definition nor the Espanso module code directly. The way I wrap the Espanso package in `nixos/modules/programs/espanso-capdacoverride/espanso-capdacoverride.nix` is quite orthogonal to the original package definition. And by overlaying `pkgs.espanso-wayland` (again, not sure this is a good approach) it requires no changes to the espanso NixOS module at all and immediately works for the corresponding home-manager module (or any other place using `pkgs.espanso-wayland`) without any changes.


> > Yes, but they're running espanso launcher, not espanso worker. I just wanted to point out that this is another indicator that the launcher does more than simply restarting espanso on failures.
> 
> Correct -- and this is part of my point. Both NixOS and Home-Manager modules are currently using `espanso daemon` -- which [is also undocumented](https://espanso.org/docs/command%20lIne/cli_list/) but seems to have been working well so far. […]
> 
> So whichever way we go, just by using nix, I think we're already pretty far off the well documented path. […]

Ah, I wasn't aware that `daemon` and `launcher` are also not documented. Very good point! That definitely eases my concerns with respect to the stability of `worker`. Still, we would have at least to figure out what problems may occur (like not reloading the configuration) without the monitoring code from `launcher` and whether one can fix them somehow (or live with them).
