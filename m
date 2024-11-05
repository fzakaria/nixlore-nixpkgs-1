From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn3: add `/etc/openvpn3/configs` to `systemd.tmpfiles`
Date: Tue, 05 Nov 2024 16:56:18 +0000
Message-ID: <353832.rc1829701931@nixpkgs.nixlore.dev>
In-Reply-To: <353832.rc1829501391@nixpkgs.nixlore.dev>
References: <353832@nixpkgs.nixlore.dev> <353832.rc1829501391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353832#discussion_r1829701931
X-GitHub-Login: JarvisCraft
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

Nice catch, thanks for noticing!
