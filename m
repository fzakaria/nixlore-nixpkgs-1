From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages: deprecate 'format = "other/pyproject"'
Date: Wed, 13 Nov 2024 14:18:57 +0000
Message-ID: <355654.c2473755839@nixpkgs.nixlore.dev>
In-Reply-To: <355654@nixpkgs.nixlore.dev>
References: <355654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355654#issuecomment-2473755839
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess when converting format = "pyproject"; to pyproject = true, you often need to add setuptools to build-system no ?

In many cases, simply change `nativeBuildInputs` to `build-system`. However, we cannot change them automatically.  This is because nativeBuildInputs may contain other non-python modules, for example, `rustc`, `pkg-config`, and `makeWrapper`. And there are over 2,000 python modules that have nativeBuildInputs.

Also, to change `format = setuptools`, setuptools should be added to `build-system`, but it causes the build system to change. It means, dependency checks or something will become blockers, and we will also need a number of manual fixes.
