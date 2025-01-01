From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/build: init
Date: Wed, 01 Jan 2025 04:48:49 +0000
Message-ID: <368690.c2566846047@nixpkgs.nixlore.dev>
In-Reply-To: <368690@nixpkgs.nixlore.dev>
References: <368690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368690#issuecomment-2566846047
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why would you need to re-compute anything ?

The implementation in `ci/eval/compare` doesn't differentiate between dependencies being rebuilt and paths being directly changed in a PR. As I said in the initial comment

> I don't think we want to be basically running nixpkgs-review for every PR

as OfBorg never did that either. I get why we still can't do this though, since

> builds of attributes can be very resource-intensive

is totally true, especially when it's not on our own infra anymore. I hadn't considered it blocking evaluations either :(

> I did some experiments to run the CI in the github fork instead of the NixOS org.
Problem is reporting though: https://github.com/Mic92/nixpkgs/blob/main/.github/workflows/build.yml

This seems like a nice idea. I'd love to follow up on Matrix about it sometime soon!

In any case, thanks to everyone for their time. Seems this isn't the solution
