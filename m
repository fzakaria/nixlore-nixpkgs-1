From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/PULL_REQUEST_TEMPLATE: re-think PR testing
Date: Tue, 14 Jan 2025 19:07:52 +0000
Message-ID: <353578.c2590900816@nixpkgs.nixlore.dev>
In-Reply-To: <353578@nixpkgs.nixlore.dev>
References: <353578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353578#issuecomment-2590900816
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to echo the feedback that the PR template is already quite long, and I'm not convinced that making it longer gives us the intended effect: I suspect it will just lead to people reading it even less because it's _too_ long.  In particular also because not all the information is relevant for each PR, and it's hard to navigate and read in the PR editor. Furthermore it duplicates information in other contributing docs, making it harder to keep it in sync. I suggest reading the discussions in [this recent Lobsters discussion](https://lobste.rs/s/bjix2b/undefeated_pull_request_template) where some of the same sentiment has been shared.

My vision with contributor documentation after https://github.com/NixOS/nixpkgs/pull/245243 (where I rectified part of contributor docs being duplicated and out of sync) is that:
- The PR template be stripped down to a very generic minimal outline along the lines of
  > - [ ] Followed the [generic guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#conventions)
  > - [ ] Followed the [change-specific guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#overview)
  > - [x] This change is user-facing ``
  >   - [ ] Breaking change?
  >   - [ ] Changelog written?
  >   - [ ] Documentation updated?
  > - [ ] Tested how?

- All contributor docs be rendered in an easily-searchable and cross-linked way, such that we can add a dedicated link to each checkbox, which then points users to specific instructions based on what they change. So e.g. the "Tested how?" checkpoint would link to a markdown doc like:
  > Different parts of Nixpkgs are tested differently:
  > - `pkgs`: See [here](https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-tests)
  > - `nixos`: See [here](https://github.com/NixOS/nixpkgs/tree/master/nixos#testing-changes)
  > - `lib`: See [here](https://github.com/NixOS/nixpkgs/tree/master/lib#running-tests)
  > - ...

  A generic start is [the overview in `CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#overview).

This way, the goal stops becoming "making the best tradeoff between useful information and template length", but rather "how to organise contributor docs in the most efficient way".
