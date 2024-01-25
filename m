From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: cleanup unnecessary generic function
Date: Thu, 25 Jan 2024 09:11:03 +0000
Message-ID: <281785.rc1466058774@nixpkgs.nixlore.dev>
In-Reply-To: <281785.patch.f2be8e2b5e28@nixpkgs.nixlore.dev>
References: <281785@nixpkgs.nixlore.dev> <281785.patch.f2be8e2b5e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281785#discussion_r1466058774
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openvpn/default.nix b/pkgs/tools/networking/openvpn/default.nix
> @@ -19,72 +19,58 @@
>  
>  let
>    inherit (lib) versionOlder optional optionals optionalString;
> +  withIpRoute = stdenv.isLinux && (versionOlder version "2.5.4");

I suggest the following:

1. get rid of `withIpRoute` as we are no longer packaging 2.5
2. use the `finalAttrs:` pattern (for the lack of a better name)
3. move version and hash into the call to `fetchurl`.

~However, I don't recall - why is iproute2 only needed for versions < 2.5.4?~
