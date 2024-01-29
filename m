From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 12:59:27 +0000
Message-ID: <283768.rc1469558745@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.ad828be1ca61@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.ad828be1ca61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469558745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netclient/package.nix b/pkgs/by-name/ne/netclient/package.nix
> @@ -1,34 +1,69 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +    installShellFiles
> +  ];
>  
> -  hardeningEnabled = [ "pie" ];
> +  NETCLIENT_AUTO_UPDATE = "disabled";
> +  NETCLIENT_INIT_TYPE = if lib.meta.availableOn stdenv.hostPlatform systemd then "systemd" else "";

```suggestion
  NETCLIENT_INIT_TYPE = lib.optionalString (lib.meta.availableOn stdenv.hostPlatform systemd) "systemd";
```
