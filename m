From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Thu, 23 Nov 2023 02:58:04 +0000
Message-ID: <268378.c1823765237@nixpkgs.nixlore.dev>
In-Reply-To: <268378@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#issuecomment-1823765237
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It doesn't work with 3.10 nor 3.12. See one of my review comments.

Then I suggest using, like I mentioned, ``python3Packages.pythonOlder`` and/or ``python3Packages.pythonAtleast``.
1. ``python311.pkgs`` breaks splicing.
2. Using ``python3Packages`` fixes package splicing, which is important for cross-compilation. In this specific case, you may want to use ``python311Packages``, and add a comment explaining why you can't just use ``python3Packages``.
3. Assuming for some reason we absolutely can't just add this to the usual python-packages and let that take care of all of this with ``pythonOlder`` and/or ``pythonAtleast`` ensuring we don't use non-3.11.

>Why? python-packages.nix is for python libraries/modules: this is just an application that happens to be written in python, it's not a python package even in the technical sense.

Honestly, I'm unsure as to the whole scope of what python-packages covers. It just seems like to me if we add a pyproject.toml we should be able to use it like any other python project and install it the same way, and just redirect the stuff we need to redirect to /var in the module. Perhaps I'm not the most qualified on this matter, but it made sense when I suggested it.

>Note that this may fail if the PR branch is force pushed. It's better to fetch only a commit diff, so after it has been merged.

Github commits stay even if the branch is force pushed, I probably should have been more specific and told you to fetch the commits from the PR, not just ``pr/(number).patch``. AFAIK you can even get a range of commits and get the patch from that instead if you don't want to fetch each individually.
