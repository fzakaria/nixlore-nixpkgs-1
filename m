From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strfry: init at 1.0.4
Date: Thu, 27 Mar 2025 16:43:29 +0000
Message-ID: <385587.rc2017108400@nixpkgs.nixlore.dev>
In-Reply-To: <385587.patch.dfd82bf3e5b6@nixpkgs.nixlore.dev>
References: <385587@nixpkgs.nixlore.dev> <385587.patch.dfd82bf3e5b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385587#discussion_r2017108400
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/strfry.nix b/nixos/modules/services/web-apps/strfry.nix
> @@ -0,0 +1,162 @@
> [...]
> +        User = "strfry";
> +        Group = "strfry";
> +        Restart = "on-failure";
> +
> +        RuntimeDirectory = "strfry";
> +        StateDirectory = "strfry";
> +        WorkingDirectory = cfg.settings.db;
> +

In case the `db` option is set to something else
```suggestion
        ReadWritePaths = [ cfg.settings.db; ];
```
