From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.elpi: use release tarball
Date: Fri, 20 Sep 2024 14:04:52 +0000
Message-ID: <343266.rc1768689896@nixpkgs.nixlore.dev>
In-Reply-To: <343266.rc1768603061@nixpkgs.nixlore.dev>
References: <343266@nixpkgs.nixlore.dev> <343266.rc1768603061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343266#discussion_r1768689896
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
> @@ -7,41 +8,41 @@
> [...]
> -    else if lib.versionAtLeast ocaml.version "4.07" then "1.15.2" else "1.14.1"
> +    else "1.15.2"
>  }:
>  
>  let p5 = camlp5; in
>  let camlp5 = p5.override { legacy = true; }; in
>  
> -let fetched = coqPackages.metaFetch ({

The hashes you put do not match mine :thinking: 
```raw
$ nix-build -A coqPackages_8_20.coq.ocamlPackages.elpi                                        (ocaml-elpi-clean|✚1)
these 2 derivations will be built:
  /nix/store/rfr5ih6dps8qxhld5ybczg1n41dhvg62-source.drv
  /nix/store/m7nvgzdpy70cw69kl83p4ys6hjvvpx39-ocaml4.14.2-elpi-1.18.1.drv
building '/nix/store/rfr5ih6dps8qxhld5ybczg1n41dhvg62-source.drv'...

trying https://github.com/LPCIC/elpi/releases/download/v1.18.1/elpi-1.18.1.tbz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 1251k  100 1251k    0     0  1690k      0 --:--:-- --:--:-- --:--:-- 2296k
unpacking source archive /build/elpi-1.18.1.tbz
error: hash mismatch in fixed-output derivation '/nix/store/rfr5ih6dps8qxhld5ybczg1n41dhvg62-source.drv':
         specified: sha256-rrIv/mVC0Ez3nU7fpnzwduIC3tI6l73DjgAbv1gd2v0=
            got:    sha256-NgRCFgzxOM7MCpMdnwxY/yYcoA8WKo+ZJrKJy1bWo0U=
error: 1 dependencies of derivation '/nix/store/m7nvgzdpy70cw69kl83p4ys6hjvvpx39-ocaml4.14.2-elpi-1.18
```
