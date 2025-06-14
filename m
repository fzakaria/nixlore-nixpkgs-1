From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Workflow "Label PR" fails for old PRs ("Artifact has expired")
Date: Sat, 14 Jun 2025 17:02:25 +0000
Message-ID: <416719.c2972874474@nixpkgs.nixlore.dev>
In-Reply-To: <416719@nixpkgs.nixlore.dev>
References: <416719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416719#issuecomment-2972874474
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, let me understand what you mean there... you mean we could pre-create a map of maintainers/owners to all existing files, and then only check the list of changed files for each PR?

I like the idea, because it would allow us to label much quicker after changes - we wouldn't need to wait for eval to happen first.

I wonder how big such a map would be. Certainly a few megabyte. But it could work.

We'd need to maintain such a map for each target branch, though. So it should probably be created as part of the Eval workflow running on the push event of the target branch (?).

Then we could just fetch the latest map in the scheduled workflow and label off of that?

(Is that roughly what you had in mind?)
