From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-branchless: fix build
Date: Wed, 04 Sep 2024 14:15:03 +0000
Message-ID: <339023.c2329188689@nixpkgs.nixlore.dev>
In-Reply-To: <339023@nixpkgs.nixlore.dev>
References: <339023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339023#issuecomment-2329188689
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @niklaskorz I don't know if this is a valuable option but we could do something like:
> 
> ```nix
> preCheck = lib.optionals stdenv.isDarwin ''
>   # Need an UTF-8 locale for test_I test.
>   export LANG=en_US.UTF-8
> '';
> ```
> 
> Any thoughts on this approach?

That doesn't seem to change anything, but don't worry about it. If I find out _why_ darwin git would be locale-dependent here and still ignore the LANG env var, I will open another PR.
