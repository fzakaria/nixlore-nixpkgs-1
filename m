From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyperscan: replace with `vectorscan`
Date: Wed, 13 May 2026 10:27:50 +0000
Message-ID: <310772.c4439923633@nixpkgs.nixlore.dev>
In-Reply-To: <310772@nixpkgs.nixlore.dev>
References: <310772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310772#issuecomment-4439923633
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the ping and sorry for the late response.
> 
> How about switching to the prebuilt PyPI wheels instead of fixing chimera in vectorscan? Upstream's wheels statically bundle vectorscan + chimera + pcre, so we'd avoid the chimera build problem entirely and also gain aarch64 (linux/darwin) support.
> 
> This could be done either by converting `python3Packages.hyperscan` to wheel-based, or scoped in `pkgs/by-name/ba/babeldoc/python-hyperscan.nix`. I have no strong preference.

Going back from source builds is a step backwards, I'd rather not, but instead get our source build of `python3Packages.hyperscan` to use vectorscan. If upstream can use vectorscan, so should we, either by fixing the dynamic linking issues (preferred), or providing the static libs.
