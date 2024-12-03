From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: infrastructure updates
Date: Tue, 03 Dec 2024 21:51:11 +0000
Message-ID: <361563.c2515623384@nixpkgs.nixlore.dev>
In-Reply-To: <361563@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563#issuecomment-2515623384
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fair enough, even more so considering the queue wait times for ofborg and the time for things to arrive on unstable it might be better to have one PR as a whole.

We could create a long-lived branch on nixpkgs for this purpose.  There's some precedent for this in e.g. `python-updates` and `haskell-updates`, but it doesn't seem to be widespread.  Some of them are built on hydra.

Haskell and python both do mass updates from external repositories, so it's a bit of a different problem.  Usually when we're talking about mass rebuilds on dotnet, it's the sort of thing that would just go through staging.  I think this is overkill for dotnet, but it's interesting:  https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/HACKING.md

The thing with dotnet is that it's 'just about' feasible for someone to `nixpkgs-review` a change that touches all of it, which makes it very tempting to avoid staging.
