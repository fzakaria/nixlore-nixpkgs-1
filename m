From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: cleanup unnecessary generic function
Date: Thu, 25 Jan 2024 12:17:50 +0000
Message-ID: <281785.rc1466287626@nixpkgs.nixlore.dev>
In-Reply-To: <281785.rc1466058774@nixpkgs.nixlore.dev>
References: <281785@nixpkgs.nixlore.dev> <281785.rc1466058774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281785#discussion_r1466287626
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openvpn/default.nix b/pkgs/tools/networking/openvpn/default.nix
> @@ -19,72 +19,58 @@
>  
>  let
>    inherit (lib) versionOlder optional optionals optionalString;
> +  withIpRoute = stdenv.isLinux && (versionOlder version "2.5.4");

1. done
2. I could add it, but we are not currently using `rec`, so it wouldn't do anything. Do you mean something like using the `${finalAttrs.version}` in `src.url`? I was recommended against it in a [previous PR](https://github.com/NixOS/nixpkgs/pull/260887#discussion_r1359945399), fwiw.

edit: i misread your review, will apply in a moment.

> However, I don't recall - why is iproute2 only needed for versions < 2.5.4?

That comes from 75741425ce52a783a65dbbf9633bcb9451ec5c46, apparently.
