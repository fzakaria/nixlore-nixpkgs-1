From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/consul: add setting
Date: Sun, 21 Apr 2024 15:30:22 +0000
Message-ID: <292074.rc1573823091@nixpkgs.nixlore.dev>
In-Reply-To: <292074.patch.945aab095259@nixpkgs.nixlore.dev>
References: <292074@nixpkgs.nixlore.dev> <292074.patch.945aab095259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292074#discussion_r1573823091
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
> @@ -233,7 +242,7 @@ in
>          ''
>          + concatStrings (flip mapAttrsToList cfg.interface (name: i:
>            optionalString (i != null) ''
> -            echo "$delim \"${name}_addr\": \"$(getAddr "${i}")\"" >> /etc/consul-addrs.json
> +            echo "$delim \"${name}_addr\": \"${prefix name}$(getAddr "${i}")\"" >> /etc/consul-addrs.json

Rather than add a custom option, conditional logic, and string interpolating a JSON object, could `/etc/consul-addrs.json` be generated in an [RFC42-style](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)?
