From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Hyper-V fixes, and Enhanced Guest support option
Date: Tue, 18 Jun 2024 03:24:56 +0000
Message-ID: <300418.rc1643693964@nixpkgs.nixlore.dev>
In-Reply-To: <300418.patch.213121951d85@nixpkgs.nixlore.dev>
References: <300418@nixpkgs.nixlore.dev> <300418.patch.213121951d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300418#discussion_r1643693964
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/hyperv-guest.nix b/nixos/modules/virtualisation/hyperv-guest.nix
> @@ -25,40 +28,69 @@ in {
> [...]
> +          Audio support for Hyper-V (xrdp) currently only supports pulseaudio
> +        '';
> +      }];
> +      services.xrdp = {
> +        enable = true;
> +        openFirewall = true;
> +        transportMode = "vsock";
> +        address = "-1";

```suggestion
        address = "-1"; # VMADDR_CID_ANY
```
It may be helpful for future readers to know what a -1 address is.
