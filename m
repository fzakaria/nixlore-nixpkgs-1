From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Wed, 22 Nov 2023 22:50:39 +0000
Message-ID: <268378.c1823600584@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#issuecomment-1823600584
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This locks the derivation into that specific version, this is why I suggested using python3Packages.
If there are incompatibilities, we can use python3Packages.pythonOlder and/or python3Packages.pythonAtleast.

It doesn't work with 3.10 nor 3.12. See one of my review comments.

> Agreed, if anything, like mentioned before, this should be moved to python-packages/by-name, added to python-packages.nix

Why? python-packages.nix is for python libraries/modules: this is just an application that happens to be written in python, it's not a python package even in the technical sense.

> fetchpatch that upstream PR's diff into this package.

Note that this may fail if the PR branch is force pushed. It's better to fetch only a commit diff, so after it has been merged.
