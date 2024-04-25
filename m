From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: move tooling that's used within nixos and nixpkgs in-tree
Date: Thu, 25 Apr 2024 14:10:07 +0000
Message-ID: <306721.c2077297921@nixpkgs.nixlore.dev>
In-Reply-To: <306721@nixpkgs.nixlore.dev>
References: <306721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306721#issuecomment-2077297921
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I am worried about is that one needs to compromise on CI.

Thanks for raising the point about CI, it would definitely change how we have to test the relevant programs - if any of the tooling were to move in-tree, that must be a primary consideration. If it helps, I can draft how the testing would look like to make sure all the primary use cases are covered.

> issues related to these tools would get very easily drowned by all the other issues with have in nixpkgs

I agree this risk is present. nix-update specifically is in a better shape, especially since as you mentioned there are others with commit access, so I am OK with considering it a special  case of "let's not break what seems to be working".

I'm still interested in addressing the other projects mentioned. If the filed issues aren't addressed in the respective upstream projects, then they get created here anyway, and we just have to slap a "waiting for upstream fix" label or such.

> The correct move would be to move them out but keep them in the NixOS org or at least in nix-community.

`nix-init` is part of nix-community already, and the calamares scripts are part of the nixos org itself, but the bus factor in each of those cases is still 1. I myself have PRs open in both of these repos for months that basically got ignored, and it's not like we can request someone else to review because _there is only one person to review_. How does changing the repo owner solve the issues raised?

And for r-ryantm, the bot is somehow [allowed to spam the repo](https://github.com/NixOS/nixpkgs/issues/306721), but we cannot make the code changes needed to stop it from doing so, because it's yet another a one-person external project; how is that reasonable either?

The main goal of moving this in-tree would be to raise the number of people that can merge from 1 to 200-something. And in-tree PRs get more opportunity for feedback from nixpkgs contributors (since these projects have an impact on nixpkgs).
