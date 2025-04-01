From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2025-03-30
Date: Tue, 01 Apr 2025 08:41:57 +0000
Message-ID: <394722.c2768623049@nixpkgs.nixlore.dev>
In-Reply-To: <394722@nixpkgs.nixlore.dev>
References: <394722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394722#issuecomment-2768623049
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Applied the commit.

> but it [timed out](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/14159568409) after 6 hours

That's the limit per job run of GitHub actions unfortunately.

We could try to bypass it, my rough idea is this: ask nixpkgs review to first generate a list of changed packages, then divide the list to chunks, and generate a dynamic matrix of based on each chunked list. Run nixpkgs-review on each of them, we need to cache the results somewhere as other matrix may need them.
