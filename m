From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harmonia: 0.7.2 -> 0.7.3 (fixes build)
Date: Mon, 13 Nov 2023 16:26:03 +0000
Message-ID: <265404.rc1391352410@nixpkgs.nixlore.dev>
In-Reply-To: <265404.patch.fb5a897763e4@nixpkgs.nixlore.dev>
References: <265404@nixpkgs.nixlore.dev> <265404.patch.fb5a897763e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265404#discussion_r1391352410
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/harmonia.nix b/nixos/modules/services/networking/harmonia.nix
> @@ -28,6 +28,8 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    nix.settings.extra-allowed-users = [ "harmonia" ];

Since they merge, why not this instead? Using `extra-` may be confusing if someone does `allowed-users = mkForce …` or if one is setting `extra-allowed-users` outside of generated config (e.g. `include`d config or cli arg).

```suggestion
    nix.settings.allowed-users = [ "harmonia" ];
```
