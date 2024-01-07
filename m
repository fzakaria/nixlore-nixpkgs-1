From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: init boot counting
Date: Sun, 07 Jan 2024 10:01:40 +0000
Message-ID: <273062.rc1443973444@nixpkgs.nixlore.dev>
In-Reply-To: <273062.patch.eb435897a6de@nixpkgs.nixlore.dev>
References: <273062@nixpkgs.nixlore.dev> <273062.patch.eb435897a6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273062#discussion_r1443973444
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/boot-counting.md b/nixos/modules/system/boot/loader/systemd-boot/boot-counting.md
> @@ -0,0 +1,38 @@
> [...]
> +boot.loader.systemd-boot.bootCounting.enable = true;
> +services.nsd.enable = true;
> +/* rest of nsd configuration omitted */
> +
> +systemd.services.nsd = {
> +      before = [ "boot-complete.target" ];
> +      wantedBy = [ "boot-complete.target" ];
> +      unitConfig.FailureAction = "reboot";

```suggestion
  before = [ "boot-complete.target" ];
  wantedBy = [ "boot-complete.target" ];
  unitConfig.FailureAction = "reboot";
```
