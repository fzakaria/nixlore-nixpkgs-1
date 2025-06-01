From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsnet: init at 0.8.1, nixos/dsnet: init
Date: Sun, 01 Jun 2025 21:33:13 +0000
Message-ID: <408421.rc2119607356@nixpkgs.nixlore.dev>
In-Reply-To: <408421.patch.eb01e02bd5c9@nixpkgs.nixlore.dev>
References: <408421@nixpkgs.nixlore.dev> <408421.patch.eb01e02bd5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408421#discussion_r2119607356
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dsnet.nix b/nixos/modules/services/networking/dsnet.nix
> @@ -0,0 +1,364 @@
> [...]
> +in
> +{
> +  options.services.dsnet = {
> +    enable = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = "Enable dsnet as a systemd service.";
> +    };

Use mkEnableOption

```suggestion
    enable = lib.mkEnableOption "dsnet, a Wireguard VPN manager";
```
