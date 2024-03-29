From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Fri, 29 Mar 2024 14:32:52 +0000
Message-ID: <294347.rc1544578743@nixpkgs.nixlore.dev>
In-Reply-To: <294347.patch.7e1443abbba9@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev> <294347.patch.7e1443abbba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#discussion_r1544578743
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -444,7 +448,29 @@ let
>      let
>        outputs = attrs.outputs or [ "out" ];
>      in
> -    {
> +    optionalAttrs (attrs ? src.meta.homepage || attrs ? srcs && isList attrs.srcs && any (src: src ? meta.homepage) attrs.srcs) {

Hum, another suggestion:

Since you are grabbing `src.meta.homepage` regardless its existence (and dealing with the non-existence gracefully), please grab the  yet-non-existent `src.meta.repository` too.
