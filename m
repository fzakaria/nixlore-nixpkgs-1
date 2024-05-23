From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: fix tailscale ssh
Date: Thu, 23 May 2024 13:43:45 +0000
Message-ID: <311176.c2127145445@nixpkgs.nixlore.dev>
In-Reply-To: <311176@nixpkgs.nixlore.dev>
References: <311176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311176#issuecomment-2127145445
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that not every tailscale feature can be realistically tested every PR.
It could be argued that tailscale ssh should have been tested but it can also be equally argued that nixos-unstable has no formal stability guarantees and by having any integration testing via headscale is ahead of other distributions.

If this issue when using `ts_include_cli`, and symlinking as described in the official tailscale docs, is not exclusive to the nix built copy due to our wrapping, this request for more extensive testing could also be applied to tailscale rather than unpaid volunteers.

---

In order to focus on how we (as the nixpkgs maintainers for tailscale) can improve going forwards rather than focusing on past negatives here are some proposals:

* we could look to extend headscale integration tests to further tailscale features
* we could leave non-version-bump changes open longer for people who are interested in testing
  * duration to be determined, could have exceptions
  * I still think faster merging of updates should be fine, extension of headscale integration testing should assist, we could pick a duration but it must be quicker than non-version-bump changes IMO
* people concerned with the stability of tailscale could join in testing these PRs and post their experiences
  * PRs being open longer allows for more opertunity
  * individuals could be informal testers or officially sign up as maintainers
  * a method of notifying these individuals (including informal testers) would potentially be necessary

We will not catch all issues but these could help. I welcome thoughts on these proposals or additional ideas.
