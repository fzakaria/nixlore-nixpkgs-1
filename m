From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-stage-1: Fix FIDO2 udev rules
Date: Mon, 06 Jan 2025 15:18:34 +0000
Message-ID: <371384.rc1904281496@nixpkgs.nixlore.dev>
In-Reply-To: <371384.patch.fd8696a17835@nixpkgs.nixlore.dev>
References: <371384@nixpkgs.nixlore.dev> <371384.patch.fd8696a17835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371384#discussion_r1904281496
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/fido2.nix b/nixos/modules/system/boot/systemd/fido2.nix
> @@ -0,0 +1,32 @@
> [...]
> +let
> +  cfg = config.boot.initrd.systemd;
> +in
> +{
> +  options = {
> +    boot.initrd.systemd.fido2.enable = lib.mkEnableOption "systemd FIDO2 support" // {
> +      default = cfg.package.withFido2;
> +      defaultText = lib.literalExpression "boot.initrd.systemd.package.withFido2";

```suggestion
      defaultText = lib.literalExpression "config.boot.initrd.systemd.package.withFido2";
```
