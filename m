From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] handheld-daemon-ui: init at 3.2.3
Date: Tue, 08 Oct 2024 14:38:56 +0000
Message-ID: <305027.rc1792011618@nixpkgs.nixlore.dev>
In-Reply-To: <305027.patch.ac8bb4e8ba11@nixpkgs.nixlore.dev>
References: <305027@nixpkgs.nixlore.dev> <305027.patch.ac8bb4e8ba11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305027#discussion_r1792011618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/handheld-daemon.nix b/nixos/modules/services/hardware/handheld-daemon.nix
> @@ -20,7 +25,11 @@ in
> [...]
>  
>    config = mkIf cfg.enable {
> -    environment.systemPackages = [ cfg.package ];
> +    services.handheld-daemon.ui.enable = mkDefault true;
> +    environment.systemPackages = [
> +      cfg.package
> +      (mkIf cfg.ui.enable cfg.ui.package)
> +    ];

```suggestion
    environment.systemPackages = [
      cfg.package
    ] ++ lib.optional cfg.ui.enable cfg.ui.package;
```
or use mkMerge
