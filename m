From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository (fixed)
Date: Wed, 03 Apr 2024 19:08:39 +0000
Message-ID: <300313.rc1550309570@nixpkgs.nixlore.dev>
In-Reply-To: <300313.rc1550248041@nixpkgs.nixlore.dev>
References: <300313@nixpkgs.nixlore.dev> <300313.rc1550248041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300313#discussion_r1550309570
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/brscan4/default.nix b/pkgs/applications/graphics/sane/backends/brscan4/default.nix
> @@ -88,6 +88,9 @@ stdenv.mkDerivation rec {
>    meta = {
>      description = "Brother brscan4 sane backend driver";
>      homepage = "http://www.brother.com";
> +    # if we don't specify this, a default will be grapped from src,
> +    # which doesn't eval on all platforms.
> +    repository = [ ];

hmm, i see, i was actually testing with `nix eval .#pkgsCross.loongarch64-linux.brscan4.meta.repository`, which produces an error.  i suppose i can remove this altogether, hopefully it doesn't cause another hydra build failure down the line.
