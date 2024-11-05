From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/openvpn: configs supports customArguments
Date: Tue, 05 Nov 2024 15:29:37 +0000
Message-ID: <329265.rc1829560720@nixpkgs.nixlore.dev>
In-Reply-To: <329265.patch.e81d72526814@nixpkgs.nixlore.dev>
References: <329265@nixpkgs.nixlore.dev> <329265.patch.e81d72526814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329265#discussion_r1829560720
X-GitHub-Login: SuperSandro2000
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

```suggestion
      serviceConfig.ExecStart = "@${openvpn}/sbin/openvpn openvpn --suppress-timestamps --config ${configFile} ${utils.escapeSystemdExecArgs cfg.additionalArgs}";
```
see https://github.com/NixOS/nixpkgs/blob/4dd746fc58f1ef1ec8517d93da20787655c8d690/nixos/lib/utils.nix#L109-L111
