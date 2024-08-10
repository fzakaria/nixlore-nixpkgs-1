From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: make package option nullable
Date: Sat, 10 Aug 2024 21:35:15 +0000
Message-ID: <333685.rc1712744605@nixpkgs.nixlore.dev>
In-Reply-To: <333685.patch.f1348dbff368@nixpkgs.nixlore.dev>
References: <333685@nixpkgs.nixlore.dev> <333685.patch.f1348dbff368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333685#discussion_r1712744605
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -122,7 +122,7 @@ in
>    ###### implementation
>  
>    config = lib.mkIf cfg.enable {
> -    environment.systemPackages = [ cfg.package ];
> +    environment.systemPackages = lib.optional (cfg.package != null) cfg.package;

```suggestion
    environment.systemPackages = lib.optionals (cfg.package != null) [
      cfg.package
    ];
```
