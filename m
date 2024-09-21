From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove environment.noXlibs
Date: Sat, 21 Sep 2024 20:59:37 +0000
Message-ID: <341717.c2365318132@nixpkgs.nixlore.dev>
In-Reply-To: <341717@nixpkgs.nixlore.dev>
References: <341717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341717#issuecomment-2365318132
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, just stumbling over this pr and sharing my thoughts.

> This removes the environment.noXlibs option, a common footgun for new/inexperienced users of NixOS who are tempted by the promise of a lighter, more minimal system. Instead, they end up with a system that can surprise them with unexpected rebuilds or even broken builds for reasons that aren't immediately obvious.

Do you know what percentage of the `noXlibs` users are _new/inexperienced_? How many experienced users are affected by the removal of this?
So the unexpected removal of this functionality would surprise them less?
I at least stumbled over this PR only by chance.

> This creates a frustrating experience for these users, but it also wastes the time of our volunteers and contributors as they try to determine why the user is experiencing a breakage that others aren't. It's always a frustrating outcome to eventually find it's because of the user enabling this option, either indirectly without knowing (such as a recent case of using an old version of microvm that enabled it) or directly, thinking it was well-supported and couldn't possibly be the cause of their issues.

Just a thought, why not emit a "this is unsupported, don't file bug reports with it enabled" warning on evaluating this and similar options you feel they increase the support burden too much?
Maybe one could add something like _config.system.build.toplevelSupportedOptionsOnly_ so it is easy to test if a failure is caused by an unsupported option?

> The option name is a poor description of what it does: it can't completely remove X11 libraries from the system, since many packages include them without flags to disable them (and even if they did, it would be a game of whack-a-mole trying to ensure the overlay included all of them). And it goes beyond removing X11 in some cases, disabling other graphics-related functionality like Wayland, Vulkan, and CUPS. This is a nasty surprise for users who enable this thinking it will help them achieve a pure Wayland desktop. And users who really want to get rid of X11 end up frustrated that a package not included in this overlay still pulls it in. Both of these types of users would probably be better served by more precise overlays targeting the packages they care about.

So why not demand improvement instead of outright removal? One could deprecate it with a message "If you want to keep this functionality in some form please fix it before xyz deadline!".

---

> This option is causing quite a bit of avoidable problems, and rarely what people actually want. mjm provided solid reasoning as to why it would possibly be better to remove.

So avoid one kind of problem by not solving/reducing the problem of bloated closure sizes for who knows how many users? Users you think you know better what they want than themselves?

> I'm personally not sure it's a good idea to just not answer with solid reasoning on why it should stay. If that would become standard then within no time nixpkgs would become a big mess and minefield with personal preferences.

Accusing someone of "not answer[ing] with solid reasoning" without arguments and specifics seems kind of personal and subjective to me.
Why not keep the discussion technical and on track?

---

> Anyway, I don’t think the fact that people can break their systems with this option alone is reason to remove it. I think the fact that people can break their systems, that it expresses a set of preferences that most potential users find they don’t actually have when they run into what those preferences actually are, that the number of people who actually want what it expresses on reflection seems to be small (in the discussion we’ve so far been able to find maybe three enthusiastic users including you?), and that it imposes a burden on maintainers combined mean that it is causing more harm than good, as expressed at length by everyone who joined the discussion other than Sandro.

How many user are unaware of this and would be enthusiastic if they would know?
I only stumbled on this by accident and would be really surprised if this gets removed without a formal deprecation and a chance for someone to step up and address the problems.

> Honestly, though, bigger than my concerns about this specific module is that we, as a project, are simply unable to deal with situations where one person who benefits can block addressing things that are a burden on the rest of the project, in general. I don’t think that’s healthy or will lead to sustainable maintenance for the project. Oh well…

Would it be better if the person who blocks doesn't benefit or what are you suggesting?

---

> I appreciate everyone's input on this. It seems we've reached something of a consensus here, with several committers agreeing that this should be removed. I don't think it makes sense for anyone to have an absolute veto on a shared commons like Nixpkgs, so SuperSandro2000 would you be willing to remove your blocking review here so this can be merged?

What about other unaware committers and users? Is there no policy for this to seek to inform affected and invested users?

---

- Feature removal without deprecation
- Assumption aware and _enthusiastic_ users are the only ones impacted by this
- Users are painted as new/inexperienced
- The problem of bloated closure sizes and the need to reduce them seems to be mostly ignored?

:(
