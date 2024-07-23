From: "jrbp" <jrbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python312Packages.pykeepass missing runtime dependency (github tag issue upstream?)
Date: Tue, 23 Jul 2024 12:05:43 +0000
Message-ID: <329259.c2245061619@nixpkgs.nixlore.dev>
In-Reply-To: <329259@nixpkgs.nixlore.dev>
References: <329259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329259#issuecomment-2245061619
X-GitHub-Login: jrbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jrbp Good find! Do you think we should revert to 4.0.7 until this discrepancy is cleared up upstream?

@dotlambda That's probably the most straightforward thing to do atm. It looks like the v4.0.8 tag actually points to 4.1.0 code, and the 4.1.0 points to a deleted 4.0.8 branch (see https://github.com/libkeepass/pykeepass/issues/398#issuecomment-2244764169).

So the options are
1. Do nothing, so we install what appears to be a 4.0.7 commit (based on pyproject.toml) which should now run with the setuptools dependency, though we are listing it as 4.1.0 in nixpkgs which isn't ideal.
2. Point to the 4.0.8 tag (which is really 4.1.0). This actually installs the newest version, but is a bit confusing.
3. Just revert to 4.0.7 until upstream adds a fix (which really only needs to be a new git tag).
