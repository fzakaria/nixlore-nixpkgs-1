From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/homepage-dashboard: support structured config
Date: Fri, 01 Mar 2024 23:17:11 +0000
Message-ID: <291554.rc1509660489@nixpkgs.nixlore.dev>
In-Reply-To: <291554.patch.c0330351a06f@nixpkgs.nixlore.dev>
References: <291554@nixpkgs.nixlore.dev> <291554.patch.c0330351a06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291554#discussion_r1509660489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
> @@ -25,31 +27,241 @@ in
> [...]
> +      configDir = if managedConfig then "/etc/homepage-dashboard" else "/var/lib/homepage-dashboard";
> +
> +      msg = "using unmanaged configuration for homepage-dashboard will be deprecated in 24.05. "
> +        + "Please see the NixOS documentation for `services.homepage-dashboard' and add your "
> +        + "bookmarks, services, widgets, and other configuration using the options provided.";
> +    in
> +    lib.mkIf cfg.enable {
> +      warnings = if managedConfig then [ ] else [ msg ];

```suggestion
      warnings = lib.optional (!managedConfig) msg;
```
