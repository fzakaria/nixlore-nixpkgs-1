From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson_201601w: init at 1.0.1
Date: Sat, 01 Jun 2024 20:36:25 +0000
Message-ID: <316496.rc1623278546@nixpkgs.nixlore.dev>
In-Reply-To: <316496@nixpkgs.nixlore.dev>
References: <316496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316496#discussion_r1623278546
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson_201601w/default.nix b/pkgs/misc/drivers/epson_201601w/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      cp -a lib64 resource watermark $out
> +      mkdir -p $out/share/cups/model/epson-inkjet-printer-201601w
> +      cp -a ppds $out/share/cups/model/epson-inkjet-printer-201601w/
> +      cp -a Manual.txt $out/doc/
> +      cp -a README $out/doc/README.driver
> +    '';
> +
> +    meta = with lib; {

`with lib;` is problematic antipattern. Use `with lib.licenses;` and `with lib.maintainers;` below
See https://github.com/NixOS/nixpkgs/issues/208242
