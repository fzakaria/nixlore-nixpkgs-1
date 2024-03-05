From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/homepage-dashboard: support structured config
Date: Tue, 05 Mar 2024 14:08:30 +0000
Message-ID: <291554.rc1512885263@nixpkgs.nixlore.dev>
In-Reply-To: <291554.patch.c0330351a06f@nixpkgs.nixlore.dev>
References: <291554@nixpkgs.nixlore.dev> <291554.patch.c0330351a06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291554#discussion_r1512885263
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
> @@ -25,31 +27,217 @@ in
> [...]
> +        cfg.services == [ ] &&
> +        cfg.settings == { } &&
> +        cfg.widgets == [ ]
> +      );
> +
> +      configDir = if managedConfig then "/etc/homepage-dashboard" else "/var/lib/homepage-dashboard";
> +
> +      msg = "using unmanaged configuration for homepage-dashboard will be deprecated in 24.05. "

```suggestion
      msg = "using unmanaged configuration for homepage-dashboard is deprecated and will be removed in 24.05. "
```
