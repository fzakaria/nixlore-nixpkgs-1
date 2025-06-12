From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lack of reliable feedback channel for PRs
Date: Thu, 12 Jun 2025 20:32:03 +0000
Message-ID: <356607.c2968082006@nixpkgs.nixlore.dev>
In-Reply-To: <356607@nixpkgs.nixlore.dev>
References: <356607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356607#issuecomment-2968082006
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piegamesde 
> If GitHub block information was publicly available that'd be quite a safety issue, therefore I doubt that anything can be done about this with CI or automation.
>

For interactions in the sense of social media, I'd agree. There, the focus is on people, how well they get around with each other. On social media, you wouldn't expect A to block B, but then starting interactions with B.

But here, the situation is different. Through automation mechanisms we need for development, it _does_ happen that A still starts interacting with B. This is exactly what this issue is about: A blocks B through first-class Github mechanisms, but then uses project-specific automations to still interact with B, by filing PRs against code for which B is responsible.

I still agree that it may not be preferable to make blocking information completely public. But it might be important to have it available in the minimum possible way to cope with "paradox" interactions where A blocks B and then starts interacting with B.

This could work at the more public PR level as seen in some proposals seen here. This could also work by blocking A from filing PRs against code for which B is responsible, or at least showing a warning to A before doing so.

After all, if we are so concerned about A's "safety" against their code being reviewed: Why would it be important for A to file PRs against code within B's responsibility?

> > there is even the danger of users purposefully creating a PR that does not accept feedback by maintainers of affected packages.
> 
> I highly doubt anybody actually would do this, and if it happened it would a very clear case for the moderation team. So let's put any bad-faith scenarios aside.

As soon as `nixpkgs` is important enough for attackers to apply supply chain attacks against it, I would actually doubt that obvious weaknesses would go untested. Maintainer feedback is an important QA mechanism, so I don't think it should be deliberately weakened.

A moderation issue, if any, should be handled _before_ such a PR happens: If A feels the strong urge to touch code for which B is responsible, but regards it as important to do so without B being able to comment on it, A should probably ask moderation for advice. But I'd think that in most cases, A would probably fine to work on code maintained by people which whom A likes to interact.
