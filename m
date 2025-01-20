From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/locate: nobody group not working for database updates
Date: Mon, 20 Jan 2025 18:09:06 +0000
Message-ID: <375343.c2603014971@nixpkgs.nixlore.dev>
In-Reply-To: <375343@nixpkgs.nixlore.dev>
References: <375343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375343#issuecomment-2603014971
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this issue, but it only appears when using the default package and user.

Seems like some security options where made stricter, but im not exactly sure what was changed. It might be interesting to see when it started failing. To help find the issue and see how long it took for somebody to report it 

Setting just one of the following options solves the problem for me.

`
services.locate.package = pkgs.plocate;
`

`
services.locate.localuser = null;
`

It might be worth considering switching the default value for locate.package to plocate in nixpkgs anyway for one of the next stable releases. 
It appears to be much faster than locate and mlocate and users can only see files in the index, if the file itself is visible to them, so it is not a fully compatible drop-in replacement
