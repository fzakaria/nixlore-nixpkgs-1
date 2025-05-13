From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: srcOnly chromium
Date: Tue, 13 May 2025 20:54:28 +0000
Message-ID: <406603.c2877919321@nixpkgs.nixlore.dev>
In-Reply-To: <406603@nixpkgs.nixlore.dev>
References: <406603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406603#issuecomment-2877919321
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You would use `srcOnly chromium.browser` for that. You have been running `srcOnly` on the wrapper, not the unwrapped derivation.

Also, please note that this approach will not work in not work in nixpkgs. The resulting out dir is almost 15 GB in size, while https://hydra.nixos.org currently enforces a `max_output_size` of roughly 4 GB (give or take).
See <https://github.com/NixOS/infra/blob/b464b1d87008ce8b61838a7d6ae55fa9b2cd5f11/build/hydra.nix#L115>.
