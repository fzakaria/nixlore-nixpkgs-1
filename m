From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dnspython-2.6.1
Date: Mon, 18 Nov 2024 10:21:25 +0000
Message-ID: <356803.c2482590079@nixpkgs.nixlore.dev>
In-Reply-To: <356803@nixpkgs.nixlore.dev>
References: <356803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356803#issuecomment-2482590079
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This must be something system-specific then. I updated my mac and I still cannot reproduce this issue.
@gshpychka what does nix-info say about your system? 

@HPRIOR 
> Is there a way to disable the test doing impure stuff?

I would recommend against it. A change to `dnspython` will cause a rebuild of basically all your packages. This is the first time I read about an issue with `dnspython` with mac and a specific test failure..

>One change on my end that I can think of is an update to macOS 15.1 (24B83). However, previous versions of nixpkgs still work on my current system

Probably because you pull the prebuild `dns` package from the cache. The failing one is not in the cache, hence the local build which fails.
