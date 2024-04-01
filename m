From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Mon, 01 Apr 2024 17:26:33 +0000
Message-ID: <294347.rc1546622058@nixpkgs.nixlore.dev>
In-Reply-To: <294347.patch.7e1443abbba9@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev> <294347.patch.7e1443abbba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#discussion_r1546622058
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -444,7 +448,29 @@ let
> [...]
> +      # other attributes.
> +      repository = let
> +        getSrcs = attrs:
> +          if attrs ? src
> +          then
> +            [ attrs.src ]
> +          else
> +            lib.filter (src: src ? meta.homepage) attrs.srcs;

i just noticed something while testing a rewrite: this filter statement needs to be moved outside the `if`, because otherwise the case of `attrs.src` not having a `meta` attribute is not handled.
