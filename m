From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Towards unified image builders
Date: Mon, 29 Jul 2024 14:32:50 +0000
Message-ID: <324817.c2256109682@nixpkgs.nixlore.dev>
In-Reply-To: <324817@nixpkgs.nixlore.dev>
References: <324817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324817#issuecomment-2256109682
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is that unless I am mistaken systemd-repart doesn't really support ZFS and such (yet)?

Correct. I should've probably mentioned that in the initial post, but didn't think of it. repart does, however, support btrfs, which should be able to handle _most_ ZFS use-cases too. It would also not be impossible to add a custom "post-processor" that populates a blank repart partition with a ZFS. I think it should be quite easy actually.

My implementation plan is to _create_ the general new interface (i.e. `image`) first, then migrate existing builders one-by-one, with enough of a waiting period in between to catch potential hiccups. 

Thanks for adding the label!
