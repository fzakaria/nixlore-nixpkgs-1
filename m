From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quodlibet: fix build; python.senf: init at 1.5.0
Date: Tue, 13 Aug 2024 00:47:33 +0000
Message-ID: <333086.c2285139784@nixpkgs.nixlore.dev>
In-Reply-To: <333086@nixpkgs.nixlore.dev>
References: <333086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333086#issuecomment-2285139784
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All seems to work, but I think before the rebase you also had added `distutils` to the `checkInputs` - it seems that is not necessary, but why was it there before?

I've left @paveloom's [patch](https://github.com/NixOS/nixpkgs/blob/5ef3c4fbb94a8d162128e76af7f701c181aeb13f/pkgs/applications/audio/quodlibet/fix-gdist-python-3.12.patch) instead.

At first I've added `distutils` as a dependency due to build failing on distutils missing, and then I've found out that there's that patch.

I've dug a little deeper, and it turns out both [`distutils`](https://github.com/pypa/setuptools/tree/main/setuptools/_distutils) and [`setuptools`](https://github.com/pypa/setuptools/tree/main/setuptools/_distutils) have pretty much the same code copied over under the hood, which is semi-cursed (you might end up with two different distutils implementations in your python quite easily).

So to avoid having to deal with `setuptools` suddenly and somehow being incompatible with external `distutils` I think having @paveloom's patch is preferable to adding potentially different `distutils` manually.

----
Also, turned out that in pyproject packaging I didn't need `senf` either, so I removed it as well ;D
