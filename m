From: "itzwam" <itzwam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/openvpn: configs supports customArguments
Date: Sun, 29 Dec 2024 15:37:37 +0000
Message-ID: <329265.rc1899152385@nixpkgs.nixlore.dev>
In-Reply-To: <329265.rc1829560720@nixpkgs.nixlore.dev>
References: <329265@nixpkgs.nixlore.dev> <329265.rc1829560720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329265#discussion_r1899152385
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
> @@ -64,7 +80,7 @@ let
>  
>        path = [ pkgs.iptables pkgs.iproute2 pkgs.nettools ];
>  
> -      serviceConfig.ExecStart = "@${openvpn}/sbin/openvpn openvpn --suppress-timestamps --config ${configFile}";
> +      serviceConfig.ExecStart = "@${openvpn}/sbin/openvpn openvpn --suppress-timestamps --config ${configFile} ${concatMapStringsSep " " (x: "'${x}'") cfg.additionalArgs}";

:+1:
