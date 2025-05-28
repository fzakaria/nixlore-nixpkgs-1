From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.torch-bin: future-1.0.0 not supported for Python 3.13
Date: Wed, 28 May 2025 15:54:05 +0000
Message-ID: <411725.c2916842620@nixpkgs.nixlore.dev>
In-Reply-To: <411725@nixpkgs.nixlore.dev>
References: <411725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411725#issuecomment-2916842620
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package that uses future is python313Packages.torch-bin. cc @GaetanLepage @junjihashimoto 
However, that package also doesn't support Python 3.13 because there's no hash for it listed on either https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/torch/bin/binary-hashes.nix or https://download.pytorch.org/whl/torch_stable.html.

PS: This has nothing to do with your issue but you should really be using [`packageOverrides`](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#how-to-override-a-python-package-how-to-override-a-python-package).
