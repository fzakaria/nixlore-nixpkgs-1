From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: turn `settings` into a submodule
Date: Sat, 23 Mar 2024 17:23:14 +0000
Message-ID: <296616.rc1536665086@nixpkgs.nixlore.dev>
In-Reply-To: <296616.patch.5142b7afa88d@nixpkgs.nixlore.dev>
References: <296616@nixpkgs.nixlore.dev> <296616.patch.5142b7afa88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296616#discussion_r1536665086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -114,11 +114,11 @@ in
>  
>          port = mkOption {
>            type = types.port;
> -          default = if !usePostgresql then 3306 else pg.port;
> +          default = if !usePostgresql then 3306 else pg.settings.port;

```suggestion
          default = if usePostgresql then pg.settings.port else 3306;
```
