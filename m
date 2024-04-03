From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lib: fix restart/reloadTriggers when passing paths
Date: Wed, 03 Apr 2024 16:28:21 +0000
Message-ID: <298983.c2035059539@nixpkgs.nixlore.dev>
In-Reply-To: <298983@nixpkgs.nixlore.dev>
References: <298983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298983#issuecomment-2035059539
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm sorry, I try to avoid accepting excessively pedantic or trivial change suggestions to discourage them. If you insist on these changes, can you please explain:
> 
>     1. in what way the inclusion of "individually" there changes the meaning of that sentence

In a flake context these files were also copied into the store, but due to the way of the *entire* flake contents being copied, and the store path being content-addressed by all contents, that resulted in overeager restarts.

>     2. how "too often, or too little" is more descriptive than what it was previously

Too often as described in the previous section, too little, as in it being a plan path (outside flake usages) that wasn't interpolated into the store at all.

>     3. why "always" is wrong when the idempotent nature of switching to the same config is assumed to be nix's default behavior

It did not trigger a service reload in case you were not changing any of the flake contents, only if you did other changes, that resulted in a new content-addressed hash of the flake contents

>     4. if/why these changes are significant enough to block the PR

I'd like release notes to be correct. As shown in the previous points, the description was not correct. I also removed the flake-specific parts, as there's also other (non-flake) ways to trigger the same undesired behaviour. Hence the correction. You can also keep the flake mentioning as an example to make it easier to grasp, but the explanation of the underlying issue should be correct.

> I don't mean any offense, and it's nothing personal. I appreciate anyone taking the time out of their day to review PRs. This is just a policy I've adopted to address the "death by a thousand nitpicks" problem nixpkgs PRs suffers from.

And I agree, but these release notes are something read by people in half a year again, the current version is a bit squishy and raises more questions, but especially when it comes to dealing with secrets we should apply an extra bit of care.
