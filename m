From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "ci/compare: Bring back nix stats comparison"
Date: Wed, 28 May 2025 17:56:52 +0000
Message-ID: <403448.c2917163126@nixpkgs.nixlore.dev>
In-Reply-To: <403448@nixpkgs.nixlore.dev>
References: <403448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403448#issuecomment-2917163126
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [](https://github.com/NixOS/nixpkgs/actions/runs/14783264902/job/41507002379?pr=391544)
> 
> Is that the reason the commit got reverted? Or is there some context somewhere? Just for future reference/curiosity :)

Yeah there was some problem. It was merged later with this PR.
https://github.com/NixOS/nixpkgs/pull/404731

Some Problems: 
- A directoy was a link and need to be resolved by realpath, for some reason python pathlib couldn't resolve it
- In some edge cases during the transition phase one of the compared sources could not have the required stats, handled this gracefully, where it was a hard error before and made the CI fail.
