From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/victoriametrics: Add ability to pass basicAuthPassword file
Date: Mon, 27 Jan 2025 21:47:22 +0000
Message-ID: <370996.rc1931229616@nixpkgs.nixlore.dev>
In-Reply-To: <370996.patch.7618a36ab389@nixpkgs.nixlore.dev>
References: <370996@nixpkgs.nixlore.dev> <370996.patch.7618a36ab389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370996#discussion_r1931229616
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
> @@ -140,9 +164,17 @@ in
> [...]
> +          ++ lib.optional (cfg.basicAuthUsername != null) "-httpAuth.username=${cfg.basicAuthUsername}"
> +          ++ lib.optional (
> +            cfg.basicAuthPasswordFile != null
> +          ) "-httpAuth.password=file://\${CREDENTIALS_DIRECTORY}/basic_auth_password"
>          );
>  
>          DynamicUser = true;
> +        LoadCredential = lib.optional (cfg.basicAuthPasswordFile != null) [

This looks wrong. With `lib.optional` (without s) this creates
```nix
LoadCredential = [
  [ "basic_auth_password:${cfg.basicAuthPasswordFile}" ]
];
