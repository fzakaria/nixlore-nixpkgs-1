From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sphinx: re-enable cython test
Date: Mon, 06 Jan 2025 21:34:19 +0000
Message-ID: <365705.c2573966879@nixpkgs.nixlore.dev>
In-Reply-To: <365705@nixpkgs.nixlore.dev>
References: <365705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365705#issuecomment-2573966879
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OOI does this have to be cython_0? The 7.4.7 pyproject.toml [claims cython>=3.0](https://github.com/sphinx-doc/sphinx/blob/0d912c85fd3ec385432fe707f6a0678425d1e841/pyproject.toml#L98C6-L98C12), which would be normal cython, I think?

Hm, you're right. I was going off the state as it was when it was disabled in nixpkgs, which was a long while ago.

It'd maybe be better if we could break the cycle and depend on distutils somehow, but I don't see an obvious way. The setuptools hack it is then.
