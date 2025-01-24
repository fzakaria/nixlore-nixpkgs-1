From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: nixfmt tree
Date: Fri, 24 Jan 2025 13:09:52 +0000
Message-ID: <376179.c2612496683@nixpkgs.nixlore.dev>
In-Reply-To: <376179@nixpkgs.nixlore.dev>
References: <376179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376179#issuecomment-2612496683
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won’t be fixed insofar as “not needing another format again” because of the upcoming change to the formatting rules I mentioned. It does mean another entry in `.git-blame-ignore-revs` for all eternity, but that’s not the end of the world. The nature of [the upcoming change](https://github.com/NixOS/nixfmt/issues/228) means that doing it now might make `git blame` permanently worse, however, as lines are drastically rearranged and then rearranged back; `.git-blame-ignore-revs` isn’t perfect (though it’s possible it can handle that case okay; I haven’t tested).

This would also need doing on the 24.11 branch (and that commit adding to `.git-blame-ignore-revs` on both branches), otherwise backports will be a nightmare. Any pending changes on `staging` will also cause conflicts unless dealt with. That’s another thing the treewide will handle automatically.

In‐flight work should not pose a problem because of things like https://github.com/NixOS/nixpkgs/pull/363759 and https://github.com/NixOS/nixfmt/pull/277 (which will have had any kinks ironed out by the time of the treewide format, so it may actually cause less pain to wait).

Anyway, not a hard objection as long as the commit is added to `.git-blame-ignore-revs` and the branches are handled properly. I’m just saying that the upside is relatively slight and the downsides may outweigh it. Getting the details right to make the process is not a pain is why the first treewide didn’t happen many months ago and why the second is still pending on the one (IIRC) remaining blocker.
