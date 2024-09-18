From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] maintainers/scripts/activity: review management tool
Date: Wed, 18 Sep 2024 14:59:41 +0000
Message-ID: <340663.rc1765229180@nixpkgs.nixlore.dev>
In-Reply-To: <340663.rc1759722787@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev> <340663.rc1759722787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663#discussion_r1765229180
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/activity/activity.bb b/maintainers/scripts/activity/activity.bb
> @@ -0,0 +1,425 @@
> +#!/usr/bin/env bb

> This would matter in a CGI script but not the case.

I think it also matters in a CLI tool. Especially one that I'm hacking on.

> Self contained > faster.

I agree that ultimately, self-contained is pretty high up on the priority list, and I fully intend on making it so, before making this generally available.

However:

- there are more ways to do this, e.g. by compiling into a flake app, or other form of wrapper script. I have not yet decided what the best way will be, and it will depend on the use cases that might hopefully emerge
- in the current state, none of this is self-contained, even with a nix-shell shebang:
  - there are bits and pieces of functionality, that make little sense on their own
  - to get anything interesting, the scripts needs to be run multiple times and combined with other tools, e.g. see https://github.com/NixOS/nixpkgs/pull/340663#issuecomment-2351811711
  - adding the shebang at this point would give a false sense of self-containedness, that would be betrayed on first close inspection, leaving this whole effort arguably worse-off, than with forcing early users/reviewers to nix-shell themselves
  - the proposed change added `jq`, which is not used within the script, leaving me to assume that not much mental effort went into the proposal at all, rather purely mechanistic "ruling". I consider that kind of feedback to be detrimental during any exploratory coding

Still:

- Please don't consider resolution of this proposal as rejection. My motivation was and is, to keep the focus on exploration and for that, I needed to collapse the distracting threads.
