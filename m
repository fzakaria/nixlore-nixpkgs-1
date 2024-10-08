From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: install completions for all shells
Date: Tue, 08 Oct 2024 14:08:44 +0000
Message-ID: <346715.c2399963744@nixpkgs.nixlore.dev>
In-Reply-To: <346715@nixpkgs.nixlore.dev>
References: <346715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346715#issuecomment-2399963744
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I looked into this a bit more and the problem seems to be that the `register-python-argcomplete` that is added to `nativeBuildInputs` is the host version, not the build version (in my case `/nix/store/dfkxar40cwydm4dvap0v0093ws6klahy-python3.12-argcomplete-3.4.0-aarch64-unknown-linux-gnu/bin/register-python-argcomplete`). If I replace `py.pkgs.argcomplete` -> `buildPackages.python3Packages.argcomplete` it finds `/nix/store/k6pyxc68js2zrmqprg1w47i2xxk2mxl2-python3.12-argcomplete-3.4.0/bin/register-python-argcomplete` and the completions are generated correctly in cross.

I don't understand why this is the case however; if I look at for example `nixpkgs-review`, which is also a Python package that uses `register-python-argcomplete`, just putting it into the `nativeBuildInputs` is enough. I assume something happens in the complex layering of the Azure packages in particular.
