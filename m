From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpn-slice: fix script startup with python > 3.11 on darwin, modernize a little
Date: Sun, 09 Mar 2025 15:03:28 +0000
Message-ID: <385356.c2708902824@nixpkgs.nixlore.dev>
In-Reply-To: <385356@nixpkgs.nixlore.dev>
References: <385356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385356#issuecomment-2708902824
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, the build is fine, but the tool does not start afterwards. (or not without the error that distutils is missing). That is fixed by adding `setuptools` to the dependencies. Easy test: just start `vpn-slice` without parameters. It should fail because it cannot write to `/etc/hosts` (good) or because it cannot import `distutils` (bad, missing setuptools dependency).

Also, when trying to use it to actually connect to a VPN, only the variant where setuptools is part of the dependencies actually works.
