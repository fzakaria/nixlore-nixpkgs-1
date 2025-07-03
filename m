From: "Blatzar" <Blatzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Thu, 03 Jul 2025 13:47:02 +0000
Message-ID: <406725.rc2182844316@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2182380437@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2182380437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2182844316
X-GitHub-Login: Blatzar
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

I suppose the salt issue is deemed as unimportant given that there are comments in the source code about the encryption going away after OSS, and that salt is deprecated

https://github.com/NordSecurity/nordvpn-linux/blob/4.0.0/internal/crypto.go#L14
https://github.com/NordSecurity/nordvpn-linux/blob/4.0.0/internal/crypto.go#L6
https://github.com/NordSecurity/nordvpn-linux/blob/4.0.0/config/manager.go#L291
https://github.com/NordSecurity/nordvpn-linux/blob/main/ci/compile.sh#L18
