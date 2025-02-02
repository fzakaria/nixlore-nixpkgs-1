From: "Sudokamikaze" <Sudokamikaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/victoriametrics: Add ability to pass basicAuthPassword file
Date: Sun, 02 Feb 2025 18:39:48 +0000
Message-ID: <370996.rc1938552148@nixpkgs.nixlore.dev>
In-Reply-To: <370996.rc1931229616@nixpkgs.nixlore.dev>
References: <370996@nixpkgs.nixlore.dev> <370996.rc1931229616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370996#discussion_r1938552148
X-GitHub-Login: Sudokamikaze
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

Pushed fix, [d9fcd08](https://github.com/NixOS/nixpkgs/pull/370996/commits/d9fcd087b9cdeb133f17b9520c62971c6a0c6452)
