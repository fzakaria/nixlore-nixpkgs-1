From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openpam: update and move to by-name
Date: Tue, 18 Jun 2024 00:42:06 +0000
Message-ID: <316046.rc1643585363@nixpkgs.nixlore.dev>
In-Reply-To: <316046.rc1642930915@nixpkgs.nixlore.dev>
References: <316046@nixpkgs.nixlore.dev> <316046.rc1642930915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316046#discussion_r1643585363
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openpam/package.nix b/pkgs/by-name/op/openpam/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "openpam";
> +  version = "20230627";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/openpam/openpam/Ximenia/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

That was in the original derivation, but I’ve fixed it to hardcode the name in the url.
