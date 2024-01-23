From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zammad: refactor package, module and nixos-test
Date: Tue, 23 Jan 2024 13:41:46 +0000
Message-ID: <277456.rc1463299976@nixpkgs.nixlore.dev>
In-Reply-To: <277456.patch.f41f218e0df5@nixpkgs.nixlore.dev>
References: <277456@nixpkgs.nixlore.dev> <277456.patch.f41f218e0df5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277456#discussion_r1463299976
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -45,115 +79,112 @@ in
> [...]
>          };
>  
>          host = mkOption {
>            type = types.nullOr types.str;
>            default = {
>              PostgreSQL = "/run/postgresql";
> -            MySQL = "localhost";
>            }.${cfg.database.type};

Is there likely to be another option added? If there's only going to be one option, maybe we should just simplify this to
```
default = "/run/postgresql";
```
