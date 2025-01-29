From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/victoriametrics: Add ability to pass basicAuthPassword file
Date: Wed, 29 Jan 2025 22:55:37 +0000
Message-ID: <370996.rc1934767187@nixpkgs.nixlore.dev>
In-Reply-To: <370996.rc1931229616@nixpkgs.nixlore.dev>
References: <370996@nixpkgs.nixlore.dev> <370996.rc1931229616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370996#discussion_r1934767187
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

Sorry, I still have a change request: This actually works now, but imo this is not behavior that should be relied on (as `lib.optionals` should be used with a list as argument instead of a string). There are multiple ways to fix this in a nice way:

1. `lib.optional` instead of `lib.optionals`. This will produce `[ "basic_auth....." ]` as result.
```nix
LoadCredential = lib.optional (
  cfg.basicAuthPasswordFile != null
) "basic_auth_password:${cfg.basicAuthPasswordFile}";
```

2. `lib.optionals` with list as arg. This will produce `[ "basic_auth....." ]` as result.
```nix
LoadCredential = lib.optionals (
  cfg.basicAuthPasswordFile != null
) [ "basic_auth_password:${cfg.basicAuthPasswordFile}" ];
```

3. `lib.optionalString`. This will produce `"basic_auth......"` as result. This is equivalent to what you're doing currently (maybe accidentially?), but with a lib function that is intended to be used like this.

```nix
LoadCredential = lib.optionalString (
  cfg.basicAuthPasswordFile != null
) "basic_auth_password:${cfg.basicAuthPasswordFile}";
```

I have a preference to 1 or 2, as this allows easier customization for users. 1 and 2 are nearly equivalent for me, so feel free to choose what you like more :)
