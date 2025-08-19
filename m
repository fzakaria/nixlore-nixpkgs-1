From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mercurial: 6.9.4 -> 7.1
Date: Tue, 19 Aug 2025 15:42:36 +0000
Message-ID: <425152.c3201276225@nixpkgs.nixlore.dev>
In-Reply-To: <425152@nixpkgs.nixlore.dev>
References: <425152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425152#issuecomment-3201276225
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rebasing this to current nixos-unstable, the build fails due to missing pip:
```
python3 -m pip install . --prefix="/nix/store/dn2xx7aml7mphq0jjwb2h8xphpazwifw-mercurial-7.0.2" --force -v --config-settings --global-option="--rust" --no-deps --ignore-installed --no-build-isolation
/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/bin/python3: No module named pip
make: *** [Makefile:114: install-bin] Error 1
```
This seems to be fixable by adding pip to the `nativeBuildInputs` like is done with setuptools-scm already.

Additionally 7.1 has been released in the meantime, so maybe it would be a good idea to just bump to that directly?
