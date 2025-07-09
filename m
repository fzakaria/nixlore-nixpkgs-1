From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.reflex: disable flaky test
Date: Wed, 09 Jul 2025 15:58:58 +0000
Message-ID: <423001.c3053188541@nixpkgs.nixlore.dev>
In-Reply-To: <423001@nixpkgs.nixlore.dev>
References: <423001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423001#issuecomment-3053188541
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There should be no difference between `nixpkgs-review --build-args "--max-jobs 1"` and `nix-build -A python3Packages.reflex`.
> 
> I've run into cases where it builds the package for a different python version, see [#419973 (comment)](https://github.com/NixOS/nixpkgs/pull/419973#issuecomment-3006003554).

I *think* it's load-related: during that review, the load average is over 100 and the swap partition was nearly full (and this is a fairly hefty machine). A test that hits the disk at that point has several ways to fail. But I needed the test to fail reliably a few times to verify the root cause.

Though, interestingly, I ran review in one screen and tried an ordinary `nix-build` in the other to try and simulate testing under load and couldn't reproduce it. 

I dug through the code to look for weak points -- timestamps, possible timeouts, etc. -- and couldn't find any. The code in question is several years old, so it's probably an interaction between the test and our build tools.

In any case, load-sensitive failures often turn into Hydra failures and I'll typically disable such cases.
