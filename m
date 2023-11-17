From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.xnd: fix python311 build with upstream patch
Date: Fri, 17 Nov 2023 23:54:17 +0000
Message-ID: <268058.c1817265457@nixpkgs.nixlore.dev>
In-Reply-To: <268058@nixpkgs.nixlore.dev>
References: <268058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268058#issuecomment-1817265457
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package itself seems to build and run fine, but i cannot create a python environment with it. This is my tests in nixpkgs-review:
> 
> ```shell
> $ nix-shell -I nixpkgs=nixpkgs/ -p 'python311.withPackages (ps: [ ps.xnd ps.pdoc ])' --run 'pdoc xnd'
> error: collision between `/nix/store/zqwgj0cwr7ssi3jqh3jhbbsjv1kadmvf-python3.11-ndtypes-unstable-2019-08-01/include/docstrings.h' and `/nix/store/cvcwci3iplx07ln9k288ddaw7px29r23-python3.11-xnd-unstable-2019-08-01/include/docstrings.h'
> ```
> 
> I'd like to move the header into the `dev` output, but creating it will pull with it the propagated inputs, so i am at a loss.
> 
> It seems this just got merged as i am writing this, so i'll look into it myself

hmm. ndtypes and xnd are part of the same `xnd-project` ecosystem. this collision seems like it's been an issue since they were added in 2018. i am a little cloudy on the differences of out, lib, dev -- would have to grep around a little to see how to prevent the propogatedBuildInputs from going in dev -- i assume that dev should just contain headers?
