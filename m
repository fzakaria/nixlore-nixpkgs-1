From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Mon, 14 Jul 2025 20:26:58 +0000
Message-ID: <406725.rc2205747770@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2182380437@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2182380437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2205747770
X-GitHub-Login: different-error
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

Upstream responded with the following:

> The use of SALT will be removed, most likely in the next major release. This decision is based on the fact that the encrypted files are already safeguarded by operating system permissions—only the root user or members of the nordvpn group can access them. Additionally, since the SALT is included in the build variables, it can be easily accessed, reducing its effectiveness as a security measure.
This is a known thing and because of this there are already comments in the code indicating that SALT is deprecated.

> The change will most likely be part of a major release because it breaks backward compatibility. Once the application is updated without SALT and configuration files changed, the older versions will not be able to read the files anymore.

I think we can rely on the filesystem permissions and consequently ignore the security implications of the deprecated salt.
