From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Wed, 27 Mar 2024 17:46:05 +0000
Message-ID: <298048.rc1541574834@nixpkgs.nixlore.dev>
In-Reply-To: <298048.rc1539846739@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.rc1539846739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1541574834
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +, nasm
> +}:
> +
> +let
> +  version = "7.1.0";
> +in
> +clangStdenv.mkDerivation {
> +  inherit version;

then we would need `rec` which should not be used:

https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1535636936
