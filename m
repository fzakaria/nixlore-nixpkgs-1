From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/request-reviews: request codeowners from parent folders
Date: Sat, 24 May 2025 16:20:41 +0000
Message-ID: <373527.c2906912458@nixpkgs.nixlore.dev>
In-Reply-To: <373527@nixpkgs.nixlore.dev>
References: <373527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373527#issuecomment-2906912458
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd rather fork-and-update the `codeowners` tool to implement this feature, rather than this Bash business.

I have come to a similar, but different conclusion lately.. I'm thinking about re-implementing OWNERS in nix, similar to how we deal with maintainers. This would give us a few nice properties, for example like checking whether users in `owners.nix` exist merely by nix evaluation, but no api requests required like right now. One, or maybe even both, codeowners jobs could go away. Much more flexibility in terms of the matching rules, they could be implemented as nix functions etc.

One pre-requisite, for me, is to separate Eval's `tag` job from the whole eval workflow. My idea here is, that, for example, when a PR is undrafted, we don't need to re-run all of Eval, but *just* the tag job. Once we have that, it would be easily possible to just add the owners stuff into the same job: `tag` already knows about the changed files anyway. And since it's decoupled, we could then run it multiple times: Once when the PR is created, before eval is finished (at this stage it will only ping owners), then later when eval has finished (at this stage it will add maintainer pings).

This would also allow us to make it much more predictable, how many people are going to be pinged for a given PR. The status quo is, that both owners and maintainers are treated separately and each has a limit of 10. This can give you strange cases, where you end up with 11 relevant owners and none are pinged, but only 1-2 relevant maintainers (maybe of some mostly unrelated leaf packages) - but those *are* pinged. Or you end up with exactly 10 owners and 10 maintainers and ping a total of 20 people...
