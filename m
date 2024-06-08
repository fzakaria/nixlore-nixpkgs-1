From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cups-idprt-{tspl, barcode, mt888, mt890, sp900}: init
Date: Sat, 08 Jun 2024 16:32:50 +0000
Message-ID: <308317.rc1632069900@nixpkgs.nixlore.dev>
In-Reply-To: <308317.rc1628008643@nixpkgs.nixlore.dev>
References: <308317@nixpkgs.nixlore.dev> <308317.rc1628008643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308317#discussion_r1632069900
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

That's the desired behaviour though? That fetch specifically fetches version `1.4.2`. If a user overrides the `version`, the name of the `fetchurl` derivation _shouldn't_ change because it's still downloading the same `idprt_tspl_printer_linux_driver_v1.4.2.zip` file (not my name; that's iDPRT's name). Having it download with a different name in the store would be misleading.
