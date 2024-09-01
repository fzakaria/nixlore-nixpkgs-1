From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix systemd when systemd-boot is disabled
Date: Sun, 01 Sep 2024 13:40:45 +0000
Message-ID: <330296.rc1740107806@nixpkgs.nixlore.dev>
In-Reply-To: <330296.patch.ed16d1a78fb8@nixpkgs.nixlore.dev>
References: <330296@nixpkgs.nixlore.dev> <330296.patch.ed16d1a78fb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330296#discussion_r1740107806
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -113,7 +113,11 @@ let
>        "sleep.target"
>        "hybrid-sleep.target"
>        "systemd-hibernate.service"
> +      ] ++ (optionals cfg.package.withBootloader [
>        "systemd-hibernate-clear.service"
> +      "systemd-bootctl@.service"
> +      "systemd-bootctl.socket"
> +      ]) ++ [

```suggestion
      ] ++ optionals cfg.package.withBootloader [
      "systemd-hibernate-clear.service"
      "systemd-bootctl@.service"
      "systemd-bootctl.socket"
      ] ++ [
```
