From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: don't conflict pinentry package with DEs
Date: Fri, 22 Mar 2024 09:30:12 +0000
Message-ID: <296866.c2014694249@nixpkgs.nixlore.dev>
In-Reply-To: <296866@nixpkgs.nixlore.dev>
References: <296866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296866#issuecomment-2014694249
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was also the case before we started the reactor 

Gotcha: this started failing for me again since 8bf5cc266685eda1269846bd31e92abf23a8bab8/#295891 (last week), but indeed going further back I used to have to specify `pinentryFlavor`, so I guess that is equivalent.

> there is no clear way to solve this.

If it's indeed the case the pinentry program must be configured globally and cannot be configured per-session, then indeed I suppose the old behavior was 'wrong' and forcing the user to make an explicit choice here is better.
