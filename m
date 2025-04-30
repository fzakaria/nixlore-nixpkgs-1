From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: fix update script
Date: Wed, 30 Apr 2025 13:35:44 +0000
Message-ID: <403032.c2841998881@nixpkgs.nixlore.dev>
In-Reply-To: <403032@nixpkgs.nixlore.dev>
References: <403032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403032#issuecomment-2841998881
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, thanks for your review. I appreciate it.

I'd rather not touch Ninja package. Since I'm not a maintainer of it. And I'm not aware of consequences of changes there. And I see it as unrelated to the update script issue.

The choice of `nurl` over `nix-prefetch` is a matter of convenience for being shorter, cleaner. [k3s](https://github.com/NixOS/nixpkgs/commit/e2048ac05ba57ddddff9c6d91b288edf49a125ad) also uses `nurl`.

An update to etcd update script is due anyway because `etcd_3_5` package will be effectively automatically upgraded to 3.6 when 3.6 releases. (Which is already in pre-release.) Notice, current major/minor versions comes from directory name. And in the new proposed version it is static in the file. Which is a stepping stone for later unifying versions scripts (if desired). Also skips pre-releases.

Also the directory names are not normalized for nixpkgs. It should have been "_" instead of ".". Which I expect to correct before proposing "etcd_3_6" package.
