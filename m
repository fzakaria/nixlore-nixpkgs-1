From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/usbguard - add usbguard-notifier option and service
Date: Sun, 19 May 2024 02:28:03 +0000
Message-ID: <284979.rc1605931127@nixpkgs.nixlore.dev>
In-Reply-To: <284979.patch.1cd9f2b4fc79@nixpkgs.nixlore.dev>
References: <284979@nixpkgs.nixlore.dev> <284979.patch.1cd9f2b4fc79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284979#discussion_r1605931127
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/usbguard.nix b/nixos/modules/services/security/usbguard.nix
> @@ -166,7 +174,7 @@ in
>  
>    config = mkIf cfg.enable {
>  
> -    environment.systemPackages = [ cfg.package ];
> +    environment.systemPackages = if cfg.notifierEnable then [ cfg.package pkgs.usbguard-notifier ] else [ cfg.package ];

```suggestion
    environment.systemPackages = [ cfg.package ] ++ lib.optionals cfg.notifierEnable [ pkgs.usbguard-notifier ];
```
