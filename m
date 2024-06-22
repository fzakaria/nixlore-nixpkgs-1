From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fstar: fstar.lib not available anymore since NixOS 24.05 upgrade
Date: Sat, 22 Jun 2024 21:28:34 +0000
Message-ID: <321241.c2184194619@nixpkgs.nixlore.dev>
In-Reply-To: <321241@nixpkgs.nixlore.dev>
References: <321241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321241#issuecomment-2184194619
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured it out. The problem was this line:

> ```nix
>   ocamlPackages = pkgs.ocamlPackages;
> ```

Apparently the default `ocamlPackages` version in NixOS 23.11 matched the ocaml version used for building `fstar` (4.14). However, in NixOS 24.05 the default ocaml version is now 5.1, which means that `ocamlfind` was looking for libraries built for ocaml 5.1 and therefore could not find the `fstar.lib` library built with ocaml 4.14.

So the fix was to change that line into this one instead:

> ```nix
>   ocamlPackages = pkgs.ocaml-ng.ocamlPackages_4_14;
> ```
