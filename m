From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetchurl: remove most mirrors
Date: Fri, 23 May 2025 15:17:37 +0000
Message-ID: <409110.r2864799032@nixpkgs.nixlore.dev>
In-Reply-To: <409110@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110#pullrequestreview-2864799032
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I agree with removing a lot of the insecure/unmaintained/FTP mirrors, but I heavily disagree with removing mirror sites that offer more global coverage outside of the Western world, let alone removing the mirror mechanism entirely. 

Sure, mirror sites may be outdated and even questionable in terms of security and provenance, but the reality is that for a lot of us, it's to either use these mirror sites, or stare at a 300 kB/s connection for hours on end. Heck, when I'm back in China, I'm lucky to get a 200 kB/s connection to c.n.o, which makes Nix essentially unusable - in *theory*, I should be served by a nearby CDN, but in reality that means it's somewhere in the western US and the connection has to go around half of the planet with dozens of chokepoints along the way. The only way for me to use Nix with a reasonable connection speed is to use mirror sites provided by the likes of the [University of Science and Technology of China](https://mirrors.ustc.edu.cn/) or [Tsinghua University](https://mirrors.tuna.tsinghua.edu.cn/), and it's precisely these sites that are on the chopping block of this PR.

I appreciate the idealism, but pragmatically this is a no for me. Sure, you can say but you need to connect to `github.com` in order to use 99% of the packages on Nixpkgs, but that to me is in itself a big problem - sometimes [the government itself blocks access to GitHub](https://en.wikipedia.org/wiki/Censorship_of_GitHub#China), and sometimes GitHub even blocks access to Chinese users themselves [like what happened on April 13th this year](https://www.githubstatus.com/incidents/jfvgcls9swln), causing mass panic on social media as we are once again reminded how crucial GitHub is for software development, and how unreliable it can be. *Almost no one can do our damn jobs when GitHub is offline.* Sure, they may *claim* it to be an outage and a mistake, but these incidents really serve to remind us that we really ought not to put all our eggs in the same basket.

We need to reserve Nixpkgs's ability to use alternate sources for our software, because this is what happens when you rely on a monopoly. The response to being entrapped in a monopolistic system cannot be to allow the monopoly to grow even larger. I'm sure many developers from the terribly-named "third world" like the Indian subcontinent, Southeast Asia, Africa and more would share a similar sentiment.

EDIT(XII. '25): Some more catastrophic outages and corporate homogenizations and hegemonizations later, there's no way that our current dependence on a single-source-of-truth model would ever work for a colossus like Nixpkgs itself, let alone the various pieces of software within it. I still stand by my original comment — yes, dead and insecure mirrors should be culled, but we need to also find and help maintain other mirrors to replace them.
