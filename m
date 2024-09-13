From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: add system-paperless.slice
Date: Fri, 13 Sep 2024 10:07:02 +0000
Message-ID: <341278.rc1758584635@nixpkgs.nixlore.dev>
In-Reply-To: <341278.patch.b8eaa7b34077@nixpkgs.nixlore.dev>
References: <341278@nixpkgs.nixlore.dev> <341278.patch.b8eaa7b34077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341278#discussion_r1758584635
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -232,6 +233,11 @@ in
>    config = mkIf cfg.enable {
>      services.redis.servers.paperless.enable = mkIf enableRedis true;
>  
> +    systemd.slices.system-paperless = {
> +      description = "Paperless slice";
> +      documentation = [ "https://paperless.readthedocs.io" ];

```suggestion
      documentation = [ "https://docs.paperless-ngx.com" ];
```

The original project was archived, the `paperless` service in NixOS actually runs the `paperless-ngx` package :)
