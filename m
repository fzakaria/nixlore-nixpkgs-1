From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 29 Jul 2025 20:56:26 +0000
Message-ID: <406725.rc2241001911@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2182380437@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2182380437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2241001911
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,200 @@
> [...]
> +    sed -i "s|$old_ovpn_path|$new_ovpn_path|" daemon/vpn/openvpn/config.go
> +  '';
> +
> +  ldflags = [
> +    "-X main.Environment=prod"
> +    "-X main.Hash=${finalAttrs.version}"
> +    # changing the salt would result in nordvpnd crash for existing users
> +    "-X main.Salt=e91c1fee12f64ba7a12130a55d5d1d59"

Still, is there a reason to use `e91c1fee12f64ba7a12130a55d5d1d59` as the "salt" instead of `f1nd1ngn3m0` like upstream? 

https://github.com/NordSecurity/nordvpn-linux/blob/0b3fdad137785820584a927f3dc99862a1c18d99/ci/compile.sh#L25
