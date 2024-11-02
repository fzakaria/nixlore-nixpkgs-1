From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_signal-export_1.8.2_=E2=86=92_3.2.0?=
Date: Sat, 02 Nov 2024 19:37:13 +0000
Message-ID: <353082.c2453106319@nixpkgs.nixlore.dev>
In-Reply-To: <353082@nixpkgs.nixlore.dev>
References: <353082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353082#issuecomment-2453106319
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> at least one dependency sqlcipher-wheel is missing. There I am not sure how to add it. See PR.

Looks reasonable simple to package, commented in the PR and will try to package sqlcipher3 soon.

> In the pyproject.toml of signal-export the python package versions are specified. I do not know yet how to pin them in the nix build default.nix as well but I would find it reasonable to do it. (nix newbie)

You generally can't in nixpkgs. nixpkgs delivers one big python package set with one version per package. So no pinning needed.

The need to do so in some development scenarios is one of the reasons third-party projects such as poetry2nix, uv2nix, etc exist outside the tree.
