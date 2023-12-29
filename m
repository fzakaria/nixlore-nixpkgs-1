From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: fix transport plugin exe name
Date: Fri, 29 Dec 2023 09:17:38 +0000
Message-ID: <276159.rc1438108305@nixpkgs.nixlore.dev>
In-Reply-To: <276159.patch.0929716b0206@nixpkgs.nixlore.dev>
References: <276159@nixpkgs.nixlore.dev> <276159.patch.0929716b0206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276159#discussion_r1438108305
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -854,7 +854,7 @@ in
>            BridgeRelay = true;
>            ExtORPort.port = mkDefault "auto";
>            ServerTransportPlugin.transports = mkDefault ["obfs4"];
> -          ServerTransportPlugin.exec = mkDefault "${pkgs.obfs4}/bin/obfs4proxy managed";
> +          ServerTransportPlugin.exec = mkDefault "${pkgs.obfs4}/bin/lyrebird managed";

nit:
```suggestion
          ServerTransportPlugin.exec = mkDefault "${lib.getExe pkgs.obfs4} managed";
```
