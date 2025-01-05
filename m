From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Marvin v3: Tracking a PR's lifecycle
Date: Sun, 05 Jan 2025 07:39:39 +0000
Message-ID: <371069.c2571533738@nixpkgs.nixlore.dev>
In-Reply-To: <371069@nixpkgs.nixlore.dev>
References: <371069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371069#issuecomment-2571533738
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would propose renaming "4.stage: awaiting reviewers" -> "4.stage: needs reviewer" (to mimic 9.needs: maintainer) and maybe giving it a slightly different color. Unlike the other stages, reaching this stage did not ping anyone.
Also I would delay applying that stage until both nix-owners and eval pass, since both ping reviewers.

> TODO: can we track resolved/unresolved review comments?

The API docs are [here](https://docs.github.com/en/rest/pulls/reviews?apiVersion=2022-11-28#list-reviews-for-a-pull-request). They make no mention of resolved comments.

> Leverage GitHub Actions or an App to add the following labels to PRs:

I am not sure GHA can respond to all the relevant events. Probably the easiest solution would be to use the API directly with a bot account.

And you are right that the merger stages aren't really needed with `12.approvals: *`. We should also automate those label too.
