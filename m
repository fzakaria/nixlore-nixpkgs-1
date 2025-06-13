From: "wellWINeo" <wellWINeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadowsocks: add `package` option
Date: Fri, 13 Jun 2025 16:27:55 +0000
Message-ID: <407592.rc2145478509@nixpkgs.nixlore.dev>
In-Reply-To: <407592.rc2139832003@nixpkgs.nixlore.dev>
References: <407592@nixpkgs.nixlore.dev> <407592.rc2139832003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407592#discussion_r2145478509
X-GitHub-Login: wellWINeo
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

Tanks for highlight this corner case
