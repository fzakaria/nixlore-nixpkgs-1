From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove environment.noXlibs
Date: Sat, 21 Sep 2024 21:45:17 +0000
Message-ID: <341717.c2365331075@nixpkgs.nixlore.dev>
In-Reply-To: <341717@nixpkgs.nixlore.dev>
References: <341717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341717#issuecomment-2365331075
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a thought, why not emit a "this is unsupported, don't file bug reports with it enabled" warning on evaluating this and similar options you feel they increase the support burden too much? Maybe one could add something like _config.system.build.toplevelSupportedOptionsOnly_ so it is easy to test if a failure is caused by an unsupported option?

The best way to communicate that an option isn't supported is to not have it in Nixpkgs in the first place. These overlays can just as easily live in individual user's configs, where they can take responsibility for whether they work or not. Or if someone would like to maintain them in a separate repository, then that gives a clear, distinct place to go asking for support. This is not an unusual thing to do for specialized overlays that would be burdensome in Nixpkgs.

> So why not demand improvement instead of outright removal? One could deprecate it with a message "If you want to keep this functionality in some form please fix it before xyz deadline!".

I don't believe it is possible for this option to be improved to the point where it would be worth keeping it in Nixpkgs. So waiting around in vain waiting for it to be improved feels like a waste of contributor resources to me.

> So avoid one kind of problem by not solving/reducing the problem of bloated closure sizes for who knows how many users? Users you think you know better what they want than themselves?

Nothing is stopping anyone from attempting to do this exact thing, but maintaining it outside of Nixpkgs. We have many community projects that aren't a good fit for inclusion in Nixpkgs, and this could be another one.

> Would it be better if the person who blocks doesn't benefit or what are you suggesting?

The issue is not simply personally benefiting from the module. Most maintainers are users of the things they maintain, so they are motivated by being invested in its success. But maintainers need to be willing to recognize what is good for the project as a whole. If something they benefit from is detrimental to users and other contributors, they should be able to set aside their personal investment for the sake of others. Nixpkgs is a commons: a shared good that we all contribute to and benefit from. You don't get to make it worse for others just to serve your own needs.
