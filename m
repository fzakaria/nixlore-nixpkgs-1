From: "mitchallain" <mitchallain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: `runPhase` returns status
Date: Thu, 05 Dec 2024 23:49:45 +0000
Message-ID: <330751.c2521740883@nixpkgs.nixlore.dev>
In-Reply-To: <330751@nixpkgs.nixlore.dev>
References: <330751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330751#issuecomment-2521740883
X-GitHub-Login: mitchallain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To further characterize the two options that I proposed here:

Option A: ERR trap handler
- Any pipeline, list, or compound command with a non-zero exit status will trigger the trap handler and set retval nonzero
- Remaining commands in the stdenv phase variable / function may be executed

Option B: subshell with errexit option ([see above reply](https://github.com/NixOS/nixpkgs/pull/330751#issuecomment-2515440734))
- Any pipeline, list, or compound command with a non-zero exit status will cause the subshell to exit (but not the devshell)
- runPhase function can capture the subshell exit status and return that val
- Remaining commands in the phase var / function will _not_ be executed

On further reflection, I'm partial to option B. It's more consistent with [popular CI execution environments](https://circleci.com/docs/configuration-reference/#default-shell-options) and achieves the goal of making runPhase more useful in the devshell.
