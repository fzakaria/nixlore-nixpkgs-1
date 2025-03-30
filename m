From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: add keep-sorted workflow; format and sort top-level/python-packages.nix
Date: Sun, 30 Mar 2025 13:46:14 +0000
Message-ID: <391087.c2764570952@nixpkgs.nixlore.dev>
In-Reply-To: <391087@nixpkgs.nixlore.dev>
References: <391087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391087#issuecomment-2764570952
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should run more workflows in one job in general. We seem to have quite a few workflows, where the time it takes to run the actual check is **far less** than the time it takes to set up the whole job, check out the repo, etc. - quite a waste of resources, imho.

Imho, all the "checks" could go into one workflow, because they are only breaking very rarely anyway. We might need to be smart about it, so that all the checks are still run, even if one of the prior steps fails

This will also make the huge job list for each PR less cluttered.
