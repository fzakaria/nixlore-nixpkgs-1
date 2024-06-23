From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: include pre-defined spam-filter
Date: Sun, 23 Jun 2024 22:38:25 +0000
Message-ID: <321828.c2185345044@nixpkgs.nixlore.dev>
In-Reply-To: <321828@nixpkgs.nixlore.dev>
References: <321828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321828#issuecomment-2185345044
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So i found the issue. Since we migrated to the upstream systemd unit we run the preStart as root (actually not sure why) , we have `User` and `Group` set to the correct user via upstream unit and our `StateDirectory` also has the right permission.
> > What we could do (nextcloud module does similar) is creating the folders via tmpfiles.d, that fixes the test for me. Any opinions about that?
> 
> The permission issue that you are noticing is solved since PR #321806, as suggested in my previous comment. Please see the description of the linked PR for the explanation.
> 
> > edit: Okay still failing, but not due to this PR, as nixos-unstable fails on the same reason.
> > https://hydra.nixos.org/build/263945225/nixlog/2
> 
> The fix still hasn't made it to the nixos-unstable channel at the time of writing. See https://nixpk.gs/pr-tracker.html?pr=321806.
> 
> The NixOS test for stalwart-mail is actually passsing on master and for the current PR after your rebase, looking at the ofborg checks: https://github.com/NixOS/nixpkgs/pull/321828/checks?check_run_id=26574144981

Yeah okay that could be the problem, I thought I rebased my local test to master, but possibly just as reflex to nixos-unstable, as I was on a laptop and tried to avoid bigger rebuilds or something else totally stupid...

Honestly I also hadn't looked what the PR did fix..., that would have helped...🤦 

Edit: undrafted
