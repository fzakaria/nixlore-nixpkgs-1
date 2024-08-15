From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: mark as vulnerable
Date: Thu, 15 Aug 2024 02:53:47 +0000
Message-ID: <334638.c2290443343@nixpkgs.nixlore.dev>
In-Reply-To: <334638@nixpkgs.nixlore.dev>
References: <334638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334638#issuecomment-2290443343
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> None of the issues described by soatok are practically exploitable. We definitely should not disable libolm support, as having no encryption is _way_ worse than having "vulnerabilities" that cannot be exploited.

So, I agree that at the time of writing there’s no known way to exploit these vulnerabilities over the network in practice. I also agree that it’s perfectly possible that there might not be a way to exploit them at all. (And I agree that having no encryption is worse: my hope was that, given that Matrix DMs are E2E by default, users would set up an E2E proxy without the issues in the interim while the ecosystem is in flux; I thought this may be better than having to bypass the security warning. Still, I was wrong: for one thing, Pantalaimon still depends on libolm, and for another, that’s probably more churn than just bypassing the warning or switching to another client. So yes, I no longer think that part of my previous comment is a good idea at all.)

However, there’s a history here with timing attacks. They were known to be a theoretical possibility for many years, but the idea of being able to use them in a practical attack was dismissed; they were considered entirely hypothetical and not worth worrying about. Then, in 2003, we got the paper [Remote Timing Attacks are Practical](https://crypto.stanford.edu/~dabo/papers/ssl-timing.pdf), and everything changed. Exploits of timing attacks have only improved in the years since, and people have managed to wring private key material in fairly realistic network conditions out of some pretty marginal exploits.

So there’s two things here:

1. “These timing attacks aren’t practically exploitable” is something that has been said a lot historically, and ended up being untrue a lot more often than you might expect.

2. “You have to be careful about timing attacks” is sufficiently received cryptographic engineering wisdom at this point that it’s a seriously concerning sign for any critical cryptography code written in the past decade+ to be vulnerable to them.

To quote Matthew Garrett – who is far more of an expert than me – [on Hacker News](https://news.ycombinator.com/item?id=41250171):

> but also if you're going to argue that it's unclear that these issues are remotely exploitable, it'd be helpful to discuss *why* - are there external constraints that ratelimit them such that the number of packets required is infeasible in any length of time? Is all the affected key material ephemeral and rotated before it's realistic to get a large enough sample? Just vibes?

I think it would be great if it turns out that these vulnerabilities are not practically exploitable under most threat models! I want users to be safe; that’s my whole motivation here! But, still: the arguments for why it’s definitely not exploitable that I’ve seen are pretty handwave‐y and look a lot like similar historical arguments that turned out to be way overconfident. And the fact that the library has been deprecated rather than getting a fix for an issue this basic is concerning, because cryptography code that messes up table‐stakes things like this is very likely to have other issues lurking, and if anyone ever does develop a practical exploit for even this known issue, users will have no recourse.

And, I mean, here’s an excerpt from the statement in the upstream libolm repository:

> It also depends on simplistic cryptography primitive
implementations which are intended for pragmatic and education purposes rather
than security - e.g. [Brad Conte's crypto-algorithms](https://github.com/matrix-org/olm/-/blob/master/lib/crypto-algorithms/README.md).
>
> …
>
> As such as of July 2024, libolm is now officially deprecated - **please do not
use it going forwards**.

When we click the link to the README file for the cryptography algorithm implementations they use, we get this terrifying statement:

> Note that these are *not* cryptographically secure implementations. They have no resistence to side-channel attacks and should not be used in contexts that need cryptographically secure implementations.

I mean, what more can you say to that? “These are *not* cryptographically secure implementations … and should not be used in contexts that need cryptographically secure implementations”. In my view, that right there is sufficient for `knownVulnerabilities` by itself. I’ve seen it posed that nobody should be reacting to these vulnerability disclosures because they were already known for years and that line has been tucked away in that README for years. But… that’s actually more concerning, not less? They’re depending critically on code that says “this is not secure” but didn’t actually deprecate the library and say “this is not secure” until someone rediscovered some of the issues?

It doesn’t really matter how long a vulnerability has existed or if it was known or not. We set `knownVulnerabilities` based on upstream’s ability and willingness to respond to security vulnerabilities, and if we put aside opinions on the likely severity of the vulnerabilities in question for a moment, it’s hard for me to imagine a situation that more justifies warning users about the known risks they’re taking than this – the library is based on code that has a big warning saying it’s not safe, there are specific known textbook vulnerabilities in the code, upstream does not intend to fix them, and they’ve added their own big warning saying not to use the library. As a user of Matrix E2E, I’d… personally quite like to know about this state of affairs before installing a client that uses it!

I also want to be clear that I’m not trying to participate in any kind of pro‐Matrix vs. anti‐Matrix thing in this pull request, or penalize users of these clients. I use Matrix on a daily basis to work on NixOS and socialize, and am consequently invested in its ecosystem. I sincerely hope that the ecosystem can move to maintained libraries for E2E. I think it sucks that a library that is depended on by basically every non‐Element client for encryption is in this state. I really wish this whole situation wasn’t a thing. But it is, and I don’t think we can make it go away just by ignoring it. I fully expect many users will react to this security notice by shrugging, adding the package to their list of permitted insecure packages, and going about their day. That’s okay: they got the opportunity to make an informed choice, which is what matters to me.

I genuinely look forward to clients resolving this issue and leaving Matrix users safer. Rather than debating whether known vulnerabilities that won’t be fixed pass a threshold of severity and practically‐demonstrated exploits, it’d be better if we simply had confidence that clients were using safe, well‐maintained E2E implementations that will proactively address any security issues that arise in the future.
