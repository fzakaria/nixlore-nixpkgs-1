From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadowsocks: add `package` option
Date: Wed, 11 Jun 2025 10:56:45 +0000
Message-ID: <407592.rc2139832003@nixpkgs.nixlore.dev>
In-Reply-To: <407592.patch.ea143853351c@nixpkgs.nixlore.dev>
References: <407592@nixpkgs.nixlore.dev> <407592.patch.ea143853351c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407592#discussion_r2139832003
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shadowsocks.nix b/nixos/modules/services/networking/shadowsocks.nix
> @@ -164,22 +182,29 @@ in
>            (noPasswd && !noPasswdFile) || (!noPasswd && noPasswdFile);
>          message = "Option `password` or `passwordFile` must be set and cannot be set simultaneously";
>        }
> +      {
> +        # Ensure localAddress is a string if package is shadowsocks-rust
> +        assertion = !(cfg.package == pkgs.shadowsocks-rust && !lib.strings.isString cfg.localAddress);

Should probably check `pname` here. People like to override the package with `package` option.
