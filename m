From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dae: add service `after`
Date: Tue, 06 Aug 2024 04:58:42 +0000
Message-ID: <330896.rc1704909705@nixpkgs.nixlore.dev>
In-Reply-To: <330896.patch.f8d5f7a9e197@nixpkgs.nixlore.dev>
References: <330896@nixpkgs.nixlore.dev> <330896.patch.f8d5f7a9e197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330896#discussion_r1704909705
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dae.nix b/nixos/modules/services/networking/dae.nix
> @@ -129,6 +129,8 @@ in
>              });
>          in
>          {
> +          after = [ "network-online.target" "systemd-sysctl.service" ];
> +          wants = [ "network-online.target" ];

```suggestion
```
Network should come up automatically on `nixOS` and doesn't need to be explicitly added to `wants`
