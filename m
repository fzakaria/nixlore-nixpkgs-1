From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move `lib` to a separate repository
Date: Fri, 14 Feb 2025 09:24:49 +0000
Message-ID: <381862.c2658718579@nixpkgs.nixlore.dev>
In-Reply-To: <381862@nixpkgs.nixlore.dev>
References: <381862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381862#issuecomment-2658718579
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I love the idea and I am very much for it :rocket:, but I keep thinking of various edge-cases the more and more I think about automatic mirroring.

Should `lib->nixpkgs` ports target `master` or `staging`? Can this be automatically determined? What should happen if change A is merged into nixpkgs `master`, but then change B which relies on A has to go through `staging` before it has synced A from `master`?

What should happen if additional changes are merged into the `lib` repo while a `lib->nixpkgs` port PR is still open? Should the port PR be force-pushed (affecting review and CI), or should additional mirroring PRs wait until the previous PR has been merged?

Can `lib` also be mirrored to `release-xx.yy`? Should it? Should we have branches like `master`, `release-xx.yy` in the `lib` repo like in `nixpkgs` and mirror each automatically, or should we instead do backports manually and allow PRs to touch `nixpkgs@release-xx.yy/lib`? 

Should we support mirroring from `nixpkgs` back to `lib`? If no: what happens if something is merged into `nixpkgs/lib` anyway? This _could_ become neccesary in staging-next, or it could happen through merging some old PR that has yet to run the "don't touch lib pls" CI action.

Should mirroring only sync the files, or should the commits and their messages also be mirrored? Can we do so while preserving commit signatures? Should we rewrite commit messages such that references to PRs and issues reference the correct repo? (i.e. `nixos/nixpkgs#123` and `nixos/lib#123`)
