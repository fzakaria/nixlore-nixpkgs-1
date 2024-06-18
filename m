From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs eval time is increasing too fast
Date: Tue, 18 Jun 2024 06:59:17 +0000
Message-ID: <320528.c2175295473@nixpkgs.nixlore.dev>
In-Reply-To: <320528@nixpkgs.nixlore.dev>
References: <320528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320528#issuecomment-2175295473
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is only getting worse unless we do something. Question is what?

## Reduce the size of nixpkgs

* [ ] Removing packages marked as broken
* [ ] Removing leaf packages without a maintainer
* [ ] Removing inactive maintainer (already happens every once in a while)
* [ ] Maybe we should start becoming more picky about packages that we accept in nixpkgs? -> RFC: Relevance criteria for packages accepted in nixpkgs

## Make nixpkgs evaluation faster or at least don't regress

* [ ] Make nix-eval-jobs not write out derivations so it's closer in speed per derivation like nix-env but also can use multiple threads. However don't expect linear speed-up with increasing threads since a lot of packages will be evaluated several times as we split of eval over several cores.
* [ ] Port over remaining performance fixes from lix to nix (8% speed-up for "hello" in my micro-benchmark)
* [ ] Better performance measurement tools for nixpkgs i.e. https://github.com/NixOS/nix/pull/9967 to make our nix code faster and give better feedback to nix core developers to find out what is slow
* [ ] More emphasize on performance when reviewing changes. I believe ofborg reports some performance metrics?
* [ ] Add "evaluation time" to nixpkgs-review reports if evaluation was done locally.
