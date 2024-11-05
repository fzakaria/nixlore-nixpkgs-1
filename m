From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn3: add `/etc/openvpn3/configs` to `systemd.tmpfiles`
Date: Tue, 05 Nov 2024 14:54:56 +0000
Message-ID: <353832.rc1829501391@nixpkgs.nixlore.dev>
In-Reply-To: <353832.patch.3f2bbfd68b79@nixpkgs.nixlore.dev>
References: <353832@nixpkgs.nixlore.dev> <353832.patch.3f2bbfd68b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353832#discussion_r1829501391
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
> @@ -101,7 +101,12 @@ in {
>        };
>      };
>  
> -    systemd.packages = [ cfg.package ];
> +    systemd = {
> +      packages = [ cfg.package ];
> +      tmpfiles.rules = [
> +        "d /etc/openvpn3/configs 0755 openvpn openvpn - -"

shouldn't this have 0750 permissions?

https://github.com/OpenVPN/openvpn3-linux/blob/75abb7dc9366ba85fb1a144d88f02a1e8a62f538/src/ovpn3cli/commands/init-config.cpp#L477

p.s. I don't know cpp at all :D
