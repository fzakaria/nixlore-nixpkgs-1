From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] frigate: coral tpu support, audio model, nvidia ffmpeg hwaccel, other fixes
Date: Fri, 22 Nov 2024 05:38:49 +0000
Message-ID: <357717.rc1853313689@nixpkgs.nixlore.dev>
In-Reply-To: <357717.patch.2b2a669741df@nixpkgs.nixlore.dev>
References: <357717@nixpkgs.nixlore.dev> <357717.patch.2b2a669741df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357717#discussion_r1853313689
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/coral.nix b/nixos/modules/hardware/coral.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  config = mkMerge [
> +    (mkIf (cfg.usb.enable || cfg.pcie.enable) {
> +      users.groups.coral = { };
> +    })
> +    (mkIf cfg.usb.enable {
> +      services.udev.packages = with pkgs; [ libedgeptu ];

```suggestion
      services.udev.packages = with pkgs; [ libedgetpu ];
```
