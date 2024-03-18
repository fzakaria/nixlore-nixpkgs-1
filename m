From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update pkgs/build-support/coq/default.nix to match new best practices
Date: Mon, 18 Mar 2024 20:12:08 +0000
Message-ID: <294372.c2004868372@nixpkgs.nixlore.dev>
In-Reply-To: <294372@nixpkgs.nixlore.dev>
References: <294372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294372#issuecomment-2004868372
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> functions might jump from one to the other and it looks sensible not to break script just because they do

1. if a function moves from `lib` to `builtins`, nixpkgs will almost certainly provide an alias
2. a function moving out of `builtins` could only happen during major nix versions
3. it is entirly possible for two functions to have the same name and different semantics, see `pkgs.fetchurl` and `builtins.fetchurl`
