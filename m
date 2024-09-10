From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add option typesHashMaxSize
Date: Tue, 10 Sep 2024 22:43:53 +0000
Message-ID: <341072.rc1752892926@nixpkgs.nixlore.dev>
In-Reply-To: <341072.patch.d856c0374dde@nixpkgs.nixlore.dev>
References: <341072@nixpkgs.nixlore.dev> <341072.patch.d856c0374dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341072#discussion_r1752892926
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -896,6 +893,22 @@ in
>            '';
>        };
>  
> +      typesHashMaxSize = mkOption {
> +        type = types.ints.positive;
> +        default = if cfg.defaultMimeTypes == "${pkgs.mailcap}/etc/nginx/mime.types" then 2688 else 1024;
> +        defaultText = literalExpression "if cfg.defaultMimeTypes == ''$''{pkgs.mailcap}/etc/nginx/mime.types'' then 2688 else 1024";


![image](https://github.com/user-attachments/assets/403ed074-7880-4cd6-be24-f3d0cc68ec18)


```suggestion
        defaultText = literalExpression ''if cfg.defaultMimeTypes == "''${pkgs.mailcap}/etc/nginx/mime.types" then 2688 else 1024'';
```
