From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: create outputsToInstall outputs in main derivation
Date: Thu, 04 Jan 2024 19:08:52 +0000
Message-ID: <270232.c1877622507@nixpkgs.nixlore.dev>
In-Reply-To: <270232@nixpkgs.nixlore.dev>
References: <270232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270232#issuecomment-1877622507
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PS: an artificial example is
```shellSession
$ nix-instantiate --eval -I nixpkgs=. --expr 'with import <nixpkgs> { }; (texliveInfraOnly.withPackages (ps: [ bind ])).meta.outputsToInstall'
[ "out" "man" "dnsutils" "host" ] 
```
I hope this clarifies what is going on with `outputsToInstall`.
