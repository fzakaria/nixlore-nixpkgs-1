From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.10.0 -> 0.10.1
Date: Thu, 25 Jul 2024 10:10:37 +0000
Message-ID: <329637.c2249969171@nixpkgs.nixlore.dev>
In-Reply-To: <329637@nixpkgs.nixlore.dev>
References: <329637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329637#issuecomment-2249969171
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How would I be able to build them one after the other using nixpkgs-review?
> 
> I don't think that this is possible.

I think it's possible passing `-j1` to nixpkgs-review (you can pass nix flags to it) but that would slow down things a lot. What you can do instead is run a first nixpkgs-review and then rerun it with `-j1`. The 2nd time it will build fewer packages ,the rest being in cache and so the build is more likely to succeed. neotest and redis have flaky test phases for instance.
