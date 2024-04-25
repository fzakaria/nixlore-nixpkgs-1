From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 1.21.11-1 -> 7.0.0
Date: Thu, 25 Apr 2024 17:47:06 +0000
Message-ID: <306341.c2077831081@nixpkgs.nixlore.dev>
In-Reply-To: <306341@nixpkgs.nixlore.dev>
References: <306341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306341#issuecomment-2077831081
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens reached out to me on matrix yesterday, and we had a nice chat where we could clarify a few things in private.

I don't have the spoons to look again into this today or tomorrow, due to the whole nix community situation and all, unfortunately.

There might be things that could be polished but ehh, that's by no means a priority.

Reverting the `fetchPost`+`leaveDotGit` thingy in favor of hardcoding it is also fine with me.
I had a think and if we ever /actually/ need it again (which is unlikely given the LTS series will have proper releases, instead of `rev`s on a branch), we can easily re-add it again.

Thanks a lot for the private chat @adamcstephens :)

I'll dismiss my review now, so merging is no longer blocked.

I won't give this my explicit approval because I didn't look as thorough into this as I would usually do, due to lack of spoons and time.

But feel free to merge this nonetheless, please.

Thanks a lot for rebasing the patches, too!

PS: For `passthru.updateScript` to work with `fetchPost`+`leaveDotGit` and codeberg, https://github.com/Mic92/nix-update/pull/244 is needed, which hasn't been released yet. Reverting the `fetchPost`+`leaveDotGit` thingy also makes the update script work again, without that unreleased PR, so that's even more of a win, I suppose :)
