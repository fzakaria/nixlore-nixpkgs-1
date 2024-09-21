From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove environment.noXlibs
Date: Sat, 21 Sep 2024 23:53:02 +0000
Message-ID: <341717.c2365364225@nixpkgs.nixlore.dev>
In-Reply-To: <341717@nixpkgs.nixlore.dev>
References: <341717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341717#issuecomment-2365364225
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pretty much second what @ElvishJerricco and @mjm said, but just to add some more detail and address points they didn’t:

> Do you know what percentage of the `noXlibs` users are _new/inexperienced_? How many experienced users are affected by the removal of this? So the unexpected removal of this functionality would surprise them less? I at least stumbled over this PR only by chance.

We don’t collect telemetry and don’t do detailed surveys, so it’s not really possible to answer these kinds of questions. However, expert users are precisely the ones capable of maintaining overlays like this in their own configuration, tailored to their specific needs, while as @ElvishJerricco said, it’s new and inexperienced users that disproportionately have bad experiences with it. Being most useful for experts isn’t itself a reason to remove anything, which is why it’s far from the only argument in favour of removing this module that has come up in this thread. I should note, though, that even people who have been using NixOS for years are often surprised by the problems this module causes and only fully understand its implications after running head‐first in to them.

> Just a thought, why not emit a "this is unsupported, don't file bug reports with it enabled" warning on evaluating this and similar options you feel they increase the support burden too much? Maybe one could add something like _config.system.build.toplevelSupportedOptionsOnly_ so it is easy to test if a failure is caused by an unsupported option?

Adding warnings was discussed on Matrix, but rejected by Sandro on the grounds that they create noise at evaluation time that can’t easily be suppressed. I think that, like @mjm said, rather than introducing a new tier of options that we discourage and make support conditional on not using, the messaging is a lot clearer if we let these inherently subjective and open‐ended modules be maintained out of tree. The package overlay options that this module is based on already cause a high support burden and are best wielded by experts, but in that case they also offer a high degree of power and flexibility, and it’s far more clear to users exactly what they’re opting in to. In this case, the calculus comes out a lot worse.

> So why not demand improvement instead of outright removal? One could deprecate it with a message "If you want to keep this functionality in some form please fix it before xyz deadline!".

It’s not that there’s a single, well‐defined way in which it’s broken; it’s that the task it sets out to achieve is essentially unbounded and impossible to keep maintained, and that in its partial achievement of that task it will inevitably break a wide range of packages in hard‐to‐debug ways. The problem with the option is in concept, not in implementation details.

> So avoid one kind of problem by not solving/reducing the problem of bloated closure sizes for who knows how many users? Users you think you know better what they want than themselves?

NixOS can’t hope to satisfy every single potential preference of its users. We have no choice but to make judgement calls about what we package, how we package it, and what options we spend time on maintaining and providing support for. We have a finite number of maintainers with a finite amount of time, and a finite number of people providing support. The hope is that we make the choices that are best for maintainers and users on the whole when all the relevant factors are taken into account. There’s no Linux distribution that doesn’t make assumptions about what is good for its target audience; even Linux From Scratch makes decisions for you.

This is also why we have more open‐ended customization mechanisms like overlays for expert users to adjust the system to their own needs and at their own risk. NixOS is far easier for end users to customize like this than most distributions, which is why this module is less than 100 lines in the first place, and does not need any support from the core of NixOS; anyone who wants exactly this set of package customizations will be able to copy it into their configuration, and anyone who isn’t satisfied by that because there might be new packages that bring in graphical dependencies is already not going to be well‐served by the current module, as discussed before. I agree with @mjm that having this module in an external flake would be a potential alternative that would ensure that the burden of maintaining and supporting it is better distributed, though in practice I suspect that even most users who would continue to use this module even after fully understanding it want slightly different things out of it, so copying and maintaining the relevant subset of it (and extending it to meet their own needs) is likely the better option for most users.

This PR does not remove any of the closure‐size‐reducing feature flags used by this module, and removing them is not my intent nor, I think, the intent of anyone else who has commented here. For packages that suffer especially badly in terms of closure size from optional graphical dependencies, there is no obstacle to them continuing to have these flags to disable them, or for new flags to be added to other packages with similar problems. Users adjusting those flags for the packages where this especially matters to them and and overlaying in a more targeted manner will break fewer things and pose less of a maintenance and support burden. It will also be more clear to users what they’re opting in to, and that they are not setting up a supported configuration of a stock Nixpkgs but instead customizing the package set to their own ends in ways that may cause unexpected problems. Being able to perform arbitrary overlays to the package set is a core strength of NixOS, but we can’t and shouldn’t maintain every single possible overlay people might want in the tree.

> Accusing someone of "not answer[ing] with solid reasoning" without arguments and specifics seems kind of personal and subjective to me. Why not keep the discussion technical and on track?

There are inevitably social concerns to any decision like this as well as technical ones (hence e.g. the talk of support burden), but I agree that the discussion should remain substantive. In this case though we’re talking about a blocking review where the main response was just “I’d like to keep it”, which I think was fair to object to precisely because it is not a substantive objection.

> How many user are unaware of this and would be enthusiastic if they would know? I only stumbled on this by accident and would be really surprised if this gets removed without a formal deprecation and a chance for someone to step up and address the problems.

> What about other unaware committers and users? Is there no policy for this to seek to inform affected and invested users?

It’s true that we don’t have a great way to survey users or signal deprecations in ways that don’t cause spammy alert fatigue and are surfaced to users appropriately (especially through CI builds); see [RFC 0127](https://github.com/NixOS/rfcs/blob/master/rfcs/0127-issues-warnings.md) for work on solving part of this for packages, though sadly modules are another issue. But like I said, it’s not that there is a concrete finite list of problems that need solving but that what the module does inherently creates an unbounded amount of problems. Any fix to that would involve making the module take a completely different approach to the problem, in which case of course contributions to that end would be reviewed and considered on their own merits. Thankfully, this module does not integrate deeply with the rest of NixOS (which is part of why it causes so many problems), and can easily be copied to the configurations of enthusiastic users.

Ultimately, though, as I said earlier, we can’t hope to satisfy every single preference of every single user, nor become certain of the exact impact of every single change, and we have to weigh projected benefits and downsides when making any decision like this. This PR has already received much more attention from committers, other contributors, and users than most decisions of this scale in NixOS do. I am quite confident that in this case, this PR makes the correct trade‐off in terms of our finite resources and better serving the majority of our users. Thankfully, NixOS is extremely customizable, so people don’t have to agree with us about everything to continue happily using it – they just need to be aware of what they’re getting into when they diverge from upstream, and take ownership of keeping their own adjustments working.
