From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainer-list: fix data published without consent
Date: Mon, 11 Dec 2023 00:38:15 +0000
Message-ID: <273146.c1849152794@nixpkgs.nixlore.dev>
In-Reply-To: <273146@nixpkgs.nixlore.dev>
References: <273146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273146#issuecomment-1849152794
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In order to remove that information we would have to contact GitHub support to delete the original PR, as the commit ID is still held there. Revert the history in master for all of the users. This would cause a massive disruption.
>

This is for sure. This is why I suggested to act quickly and thereby minimize the disruption if there is no other way to prevent processing of the published data.

I know this is unpleasant. This is why projects that fall under the GDPR will usually define clearly who may work with personal data, and what they may do. In our case, we might want to learn from it and implement suitable checks into `ofborg` which will error out when someone tries to merge similar PRs without being educated about the implications.

> The private information under GDPR is the name and email, but those are already in nixpkgs, and submitted voluntarily by the user. I don't think that the GitHub Account name falls under such a provision since it is by default public and should be covered by GitHub's [License Grant to Other Users](https://docs.github.com/en/site-policy/github-terms/github-terms-of-service#5-license-grant-to-other-users) and signed by the user. Given that the user's name matches exactly the handle and no attempt has been made to distantiate those, making an association claim seems to be a bit of a stretch.
>

I understand this may be non-obvious from a non-EU perspective, but the GDPR applies a concept called "purpose limitation". This means that it doesn't suffice that you were able to somehow find the personal data, even if it was easy. You still need to check whether the intended purpose (here: putting it into a text-based database meant to be immutable and feeding it into various automation systems) was permitted. If what you're stating is true and the permission stems from GitHub's License Grant, then GitHub should be able to confirm that they notified their users about the account name being transmitted to one of Nix*'s entities in order to be used like this. If this is the official position of the responsible person, I can file such a request to GitHub and check it.

I do actually doubt it, though. The License Grant you linked provides an exhaustive list of permitted usages, which does not include what was happened here. Furthermore, it states that more permissions may be granted through a license. I'm also not aware of a license I accepted where I agreed to such a usage.

So, in order to save time it might be more effective if we found some actual approaches that will help limiting further processing of the data.

> Trying to read between the lines, it seems like the real conflict is for using GitHub as a platform in the first place. If that's the case, please try to engage in it directly. It's possible to have a conversation about this over Discourse, and I think you would see that Raito will agree with you on the matter.

I think this is getting a bit off-topic, but since you brought it up: As much as various other contributors as far as I'm aware of, I'm not a big fan of GitHub und would find it attractive to abandon it at some point. But I don't think it's the right time to discuss this. It might be when the Forge Federation efforts fly some day. On the other hand, what applies here is that I regard it as additionally offending to see that my personal data had been abused for an effort to even increase dependence on GitHub, which is for sure a step in the wrong direction considering that we already have some tooling to facilitate cross-platform collaboration, and could go further from there.

I also read that @RaitoBezarius claims to agree with my position on using GitHub as a platform, considering that he suggested working on independence efforts (https://github.com/NixOS/nixpkgs/pull/272199#issuecomment-1848583981), for which I offered my help. However, this quickly turned out as implausible when only ten minutes later, he kicked off a campaign to severely limit contributions from people who prefer to keep some independence from GitHub. So, if there are really some shared goals, it might be helpful not to say something and do the opposite. Personally, I'm still available for contributing my time for better tooling that makes cross-platform collaboration easier, provided that he stops the attempt to lock me out of contributing.
