From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscaled: after NetworkManager-wait-online
Date: Thu, 26 Sep 2024 15:40:25 +0000
Message-ID: <344678.rc1777339700@nixpkgs.nixlore.dev>
In-Reply-To: <344678.patch.0d822ccdbc10@nixpkgs.nixlore.dev>
References: <344678@nixpkgs.nixlore.dev> <344678.patch.0d822ccdbc10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344678#discussion_r1777339700
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -115,6 +115,7 @@ in {
>      environment.systemPackages = [ cfg.package ]; # for the CLI
>      systemd.packages = [ cfg.package ];
>      systemd.services.tailscaled = {
> +      after = ["NetworkManager-wait-online.service"];

```suggestion
      after = lib.mkIf (config.networking.networkmanager.enable) [ "NetworkManager-wait-online.service" ];
```
