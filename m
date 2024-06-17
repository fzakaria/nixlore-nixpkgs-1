From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] railway-wallet: init at 5.17.0
Date: Mon, 17 Jun 2024 02:11:03 +0000
Message-ID: <320395.rc1642071826@nixpkgs.nixlore.dev>
In-Reply-To: <320395@nixpkgs.nixlore.dev>
References: <320395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320395#discussion_r1642071826
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/railway-wallet-bin/package.nix b/pkgs/by-name/ra/railway-wallet-bin/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "5.16.9";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Railway-Wallet/Railway-Wallet/releases/download/v${version}/Railway-linux-x86_64.AppImage";
> +    hash = "sha256-UI/eJoQFtWzP/vMumJVp8BRylmUqRMTdbAJpFYDzsh8=";
> +  };
> +
> +  meta = with lib; {

`with lib;` is problematic antipattern. Use `lib.licenses` `with lib.maintainers;` below.
