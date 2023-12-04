From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: pkgs.path
Date: Mon, 04 Dec 2023 18:49:09 +0000
Message-ID: <270292.c1839264069@nixpkgs.nixlore.dev>
In-Reply-To: <270292@nixpkgs.nixlore.dev>
References: <270292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270292#issuecomment-1839264069
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib/default.nix` is a counterexample, although could be considered in `nixpkgs` but outside Nixpkgs.
Many things in Nixpkgs need context that's not in the file, and only do "one" thing, unlike lib, so indeed most files in Nixpkgs are functions, but it doesn't follow from this that Nixpkgs would have to be a function. In fact, in the context of flakes, you can totally get away with Nixpkgs being attrsets, because you have e.g. `nixpkgs.legacyPackages.x86_64-linux.pythonPackages.flask`.

The fact that it's a function isn't very interesting by itself, especially if you might have guessed it. To me it's just necessary lead-up to talking about arguments and the return value "pkgs". It gives a bit of structure.
