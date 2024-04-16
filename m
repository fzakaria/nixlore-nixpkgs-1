From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.composable_kernel: compress output
Date: Tue, 16 Apr 2024 17:34:26 +0000
Message-ID: <299589.c2059597094@nixpkgs.nixlore.dev>
In-Reply-To: <299589@nixpkgs.nixlore.dev>
References: <299589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299589#issuecomment-2059597094
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we roll back this @mschwaig ? Or does someone have time to fix it before 24.05?

I don't quite understand the timelines involved, as far as I know this would have to be fixed until tomorrow, to get into the release.

**Until tomorrow (or within the next week even) I don't think this change can be salvaged.**
I could spend more time to look into it starting in a few days, and maybe find and easy fix but the much more likely outcome is  that this is not possible yet, because not all required components support it and we have to look at my previous proposal for working around the size limit again (https://github.com/NixOS/nixpkgs/commit/f199cf1c4eaafd411d9bec764645ff7ae433476c).

We could
* revert the changes in this PR, or
* replace them with what I proposed previously.

I would assume that getting around the Hydra size limit with either solution is something we could backport into the release later on as well (maybe after we have something working on unstable for some time)?
 In that case I think we should just revert this PR.
