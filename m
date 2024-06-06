From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cups-idprt-{tspl, barcode, mt888, mt890, sp900}: init
Date: Thu, 06 Jun 2024 02:08:32 +0000
Message-ID: <308317.rc1628688041@nixpkgs.nixlore.dev>
In-Reply-To: <308317.rc1628008643@nixpkgs.nixlore.dev>
References: <308317@nixpkgs.nixlore.dev> <308317.rc1628008643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308317#discussion_r1628688041
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-idprt/package.nix b/pkgs/by-name/cu/cups-idprt/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "cups-idprt";
> +  version = "1.4.2";
> +
> +  src = fetchurl {
> +    name = "idprt_tspl_printer_linux_driver_v${version}.zip";

Is this a requirement? I find the `rec` syntax to be both more intuitive for newbies and generally easier to read. I recognize it can be a potential source of footguns, but I'd strongly prefer to keep this as `rec` if possible.

Obviously, if it's a hard requirement I will switch to the `finalAttrs` syntax.
