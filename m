From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: make package option nullable
Date: Sun, 11 Aug 2024 00:48:55 +0000
Message-ID: <333685.rc1712838499@nixpkgs.nixlore.dev>
In-Reply-To: <333685.rc1712744605@nixpkgs.nixlore.dev>
References: <333685@nixpkgs.nixlore.dev> <333685.rc1712744605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333685#discussion_r1712838499
X-GitHub-Login: Pandapip1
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

Wouldn't the nixfmt-rfc-style be

```suggestion
    environment.systemPackages = lib.optionals (cfg.package != null) [ cfg.package ];
```

all one line if you do decide to go with `optionals`?
