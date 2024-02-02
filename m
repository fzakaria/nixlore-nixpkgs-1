From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Fri, 02 Feb 2024 19:08:54 +0000
Message-ID: <278454.rc1476556293@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1476556293
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,86 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.logrotate.settings.mealie = {
> +      enable = true;
> +      files = [ "/var/log/mealie/mealie.log" ];

If they user is able to configure the logfile position via `settings`, this should probably use the same value.

```suggestion
      files = [ (settings.MEALIE_LOG_FILE or "/var/log/mealie/mealie.log") ];
```

Have you tried whether the `/dev/stdout` hack works? That'd be preferable to log rotation I think.
