From: "leomeinel" <leomeinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: glibc-locales
Date: Wed, 13 Mar 2024 03:48:52 +0000
Message-ID: <295433.c1993367996@nixpkgs.nixlore.dev>
In-Reply-To: <295433@nixpkgs.nixlore.dev>
References: <295433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295433#issuecomment-1993367996
X-GitHub-Login: leomeinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even though it's somewhat different, I'll close this issue.

It seems like it's not related to `doas`. It probably also wasn't what you meant, but it seemed to make sense.

I tested the working fix from [this issue](https://github.com/NixOS/nixpkgs/issues/275018#issuecomment-1967404877) via adding `doas-sudo-shim` to packages and running `nix-env -iA nixos.doas-sudo-shim`, which didn't work. Also I think that `doas su`, since it makes you root, should work for rebuilding, even if `doas` doesn't.
