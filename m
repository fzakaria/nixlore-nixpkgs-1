From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nondeterministic ordering in Python 'dist-info/RECORD' files
Date: Mon, 07 Apr 2025 13:46:48 +0000
Message-ID: <384708.c2783403776@nixpkgs.nixlore.dev>
In-Reply-To: <384708@nixpkgs.nixlore.dev>
References: <384708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384708#issuecomment-2783403776
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ouch, that does not sound right. Some derivations can be quite heavy, but this sounds excessive. This is building `python3Packages.pyqt5`, right?
> 
yes but the build logs was quite similar to what I got from pydantic-core
> At the beginning of the build, does it say it'll just build this one derivation, or does it announce it'll be rebuilding many derivations?

Yes it says `these 158 derivations will be built:`
> 
> Are you almost out of memory?

not at all ~2gb out of 16gb memory, but it's using all 4 cores up to 100%

This is how I currently test inside the nixpkgs dirctory:
`nix-build . -A python3Packages.pyqt5 && nix-build . -A python3Packages.pyqt5 --check --keep-failed`
