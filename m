From: "Nobody-alias-N" <Nobody-alias-N@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valkey: 8.0.1 -> 8.0.2
Date: Fri, 17 Jan 2025 14:39:37 +0000
Message-ID: <374481.c2598512764@nixpkgs.nixlore.dev>
In-Reply-To: <374481@nixpkgs.nixlore.dev>
References: <374481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374481#issuecomment-2598512764
X-GitHub-Login: Nobody-alias-N
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I made the pr it was picked up by OfBorg, that had a failing test.
I was surprised because I managed to build the package.
I guessed that when you ran nixpkgs-review it picked up the remote result, which failed.
I synced my valkey-update branch with master, after your result. That created a new commit and that triggered GitHub Actions and not OfBorg.
And not long after that, because I did not want to have a second commit full of changes (the sync to master) I force pushed to before the sync.
You can see that after your review the github actions bot was working and some time after it started I did the force push.

I guess you are still getting the OfBorg result. Try to specify --eval github (I think that is specific to github actions, but not sure), or --eval local for local evaluation.
You might also need to delete the garbage before run from the store if you can't get the github action result and need to run it locally, I use nh clean all for that (third-party tool for convenience).

Please let me know if you succeed.
