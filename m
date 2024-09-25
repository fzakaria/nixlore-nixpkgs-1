From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pleroma: 2.6.3 -> 2.7.0
Date: Wed, 25 Sep 2024 21:27:00 +0000
Message-ID: <333283.c2375294617@nixpkgs.nixlore.dev>
In-Reply-To: <333283@nixpkgs.nixlore.dev>
References: <333283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333283#issuecomment-2375294617
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked a bit on this in the last few hours. It seems that `prometheus_phoenix` is still referenced in the `mix.lock`, but not in any other file in the repo. It also just works when removing it. I created a commit https://github.com/leona-ya/nixpkgs/commit/a19d3c42213759ae61133402f18c7c4e82a29f4c that at least passes the NixOS test. Currently I'm unable to try it on my instance tho. I made a few modifications:

* Update git hex dependencies
* Update nixos test script (it didn't work on my machine and the akkoma one seemed better)
* fix the custom patch
* remove `prometheus_phoenix` from mix.nix

Also I'm sorry for the unsolicited push, that was to the wrong repo.
