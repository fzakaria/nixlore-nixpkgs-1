From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [pulumi-language-python] Add libstdc++.so.6
Date: Tue, 31 Oct 2023 22:11:59 +0000
Message-ID: <264248.c1788107735@nixpkgs.nixlore.dev>
In-Reply-To: <264248@nixpkgs.nixlore.dev>
References: <264248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264248#issuecomment-1788107735
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens because the `pulumi` package is coming from PyPI and not from nixpkgs . You get the same error when you pip-install `grpcio` and try to use it, without Pulumi being involved.

I think when using a Python from nixpkgs, it's best to also use Python packages coming from nixpkgs. You can use `pkgs.python3.withPackages (ps: [ps.pulumi])` to get a Python which can use the `pulumi` package.
