From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pointing nix-build to a symlink to nixpkgs to build an isoImage fails
Date: Sat, 24 Feb 2024 07:32:08 +0000
Message-ID: <288170.c1962286398@nixpkgs.nixlore.dev>
In-Reply-To: <288170@nixpkgs.nixlore.dev>
References: <288170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288170#issuecomment-1962286398
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was pointed [here](https://github.com/NixOS/nixpkgs/blob/b98a4e1746acceb92c509bc496ef3d0e5ad8d4aa/nixos/modules/misc/nixpkgs.nix#L89-L92) as the source of this particular example's error

with the explanation that for some parts of this build it looks for `pkgs` in the parent directory relative to the given `nixpkgs` with `..`, which loses the link to the current directory
while presumably something still refers to the path given in the command's argument

i suspect this could be resolved by always sanitizing inputs with the equivalent of `realpath`
and am of course oblivious to any unintended consequences that would have :)
