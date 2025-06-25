From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.7.14 -> 0.7.15
Date: Wed, 25 Jun 2025 19:22:52 +0000
Message-ID: <419921.c3005890301@nixpkgs.nixlore.dev>
In-Reply-To: <419921@nixpkgs.nixlore.dev>
References: <419921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419921#issuecomment-3005890301
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait a second, doesn't this backport break the Python module? @GaetanLepage @Prince213

In `release-25.05`, `python3Packages.uv` [inherits dontUseCmakeConfigure from pkgs.uv](https://github.com/NixOS/nixpkgs/blob/c78f0df0b9264cac12ef04e1be1f3c9befab88cc/pkgs/development/python-modules/uv/default.nix#L15), which will break when you backport this PR, as this was removed only in https://github.com/NixOS/nixpkgs/pull/407665, which targetted `uv 0.7.4`.
Backporting would have to be done manually, with both `python3Packages.uv` and `pkgs.uv` being backported in the same PR, or `python3Packages.uv` first.
