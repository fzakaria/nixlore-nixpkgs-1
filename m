From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Interface for optional unfree dependencies
Date: Wed, 22 Mar 2023 00:59:41 +0000
Message-ID: <295032.c1988792977@nixpkgs.nixlore.dev>
In-Reply-To: <295032@nixpkgs.nixlore.dev>
References: <295032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295032#issuecomment-1988792977
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > With the current nixpkgs, this seems quite hard to achieve
> 
> No, you only have to replace `enableUnfree ? false` with `enableUnfree ? config.nixpkgs.config.enableUnfree` (example name) in the 8 packages that have it. Those with true can keep that. Trivial change.

My whole point is to say that this is a problem to do this.
Unfree taints a package and I would argue it is better to separate them and consider them as separate packages under different names.

It is okay to disagree on this concept of having multiple identities for package, but I am not convinced that making package silently change of nature completely based on a meta configuration flag of nixpkgs is a good idea.

I would rather consider {options of packages} ('minimal', 'normal', 'bloated') → {unfree, free} → package (whatever the order of the arguments).

> > before discussing "unfree" dependencies, there must be probably a discussion on how a end-user discovers optional dependencies
> 
> that's an unrelated topic which does not block this one. the current situation is they don't

it's an important topic because you argue in the bottom that "if a user don't care about licenses, blablabla"
but the whole question is : to what audience do we cater regarding this feature?

I mean, if enabling manually in the 1% situation is fine, then, I suppose that it's not a big deal to do `(xxx.override { enableUnfree = true; })` or `xxxUnfree` rather than `xxx`, questioning what do we even want to do here.

> > it will introduce an extra headache
> 
> yes, and that should be made very clear. and users will still complain and think nixos is bad

I mean, we have the potential to try to find the least painful path and the one which communicate properly the intents and effects to end users. So I'm not sure we need to proceed with something we think will pose problems.

> the current situation is, you have to enable it for every package separately. which is also a headache i think but maybe even if a user don't care about licenses, the free version of a package is good enough in 99% of situations and enabling it manually is totally fine in the 1% situations where specific features are needed.

I don't agree with the assessment of the situation. I run `ripgrep` on nixpkgs and I think the situation is much more nuanced.

You have plenty of different situations: drone does `enableUnfree = true;` by default and there is a drone-oss package. Same for elasticsearch versions, same for logstash, Kibana has no OSS version, it's unfree or nothing. OpenCV disable unfree by default. 7z too. libav requires unfree if you enable FAAC support. VirtualBox has unfree disabled by default.
For the SAT solver glucose, you have two identities: glucose (OSS) and glucose-syrup (unfree), correctly reflected.

I don't see any package where enabling "separately" is a pain, most of them requires an active consideration from the user, e.g. OpenCV, VirtualBox, libav, glucose.

Certainly, given the few of them, writing once the invocation to enable the unfreeness is not a big deal?
You say that "free version of a package is good enough", I'm not sure, at least, this is not consistent in nixpkgs as we have `-oss` versions rather than `-unfree` version. :)
