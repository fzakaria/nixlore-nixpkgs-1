From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pex: drop phaer from maintainers
Date: Sun, 16 Feb 2025 20:35:03 +0000
Message-ID: <382636.c2661605303@nixpkgs.nixlore.dev>
In-Reply-To: <382636@nixpkgs.nixlore.dev>
References: <382636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382636#issuecomment-2661605303
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/pex-tool/pex/pull/2599, it doesn't seem as if this repository uses `hatchling` anymore, and instead prefers setuptools, so you should probably be using that instead?

Using `setuptools`, the build fails due to `pex_build` attempting to fetch from [astral-sh's repository](https://github.com/pex-tool/pex/blob/2c66932d6645e8e542e5386eae08b9cc2dbb2a21/pex/windows/__init__.py#L59).

If you intend to use the `pex_build`, you'll have to vendor the fetched files.
`pex_build` [will avoid fetching the file](https://github.com/pex-tool/pex/blob/2c66932d6645e8e542e5386eae08b9cc2dbb2a21/pex/windows/__init__.py#L95) if it is found
