From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lack of reliable feedback channel for PRs
Date: Thu, 12 Jun 2025 19:21:03 +0000
Message-ID: <356607.c2967903326@nixpkgs.nixlore.dev>
In-Reply-To: <356607@nixpkgs.nixlore.dev>
References: <356607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356607#issuecomment-2967903326
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to summarize my understanding of the issue. The scenario described here is:
- Person A blocks Person B
- Person B maintains a package
- Person A opens a PR to change that package
- Person B is notified and can see the PR / the changes
- Person B can *not* comment on the PR (because they were blocked)

The issue here is the lack of a "feedback channel for the PR". No matter *how* a feedback channel would look like, for it to be effective, the feedback must be made available *in* the PR. Once this happens, this effectively *renders the block useless*.

But: **We should respect person A's decision to block**. So we can **not** replay any feedback into their PR.

The only sensible option for Person B is to:
- track the changes in the PR and wait for them to be merged
- if they disagree with them open a new PR to suggest their own changes to the result

The community can then sort this out between the two PRs, so that each person's personal decisions with whom to interact can be respected.

Ultimately, people are more important than code, thus we can live with potentially suboptimal code merged temporarily.

There is nothing we can or should do here with automation or different processes for an extreme edge-case here, thus closing.
