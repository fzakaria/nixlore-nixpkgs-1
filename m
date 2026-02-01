From: "sand4rt" <sand4rt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/rustical: init module
Date: Sun, 01 Feb 2026 21:42:22 +0000
Message-ID: <424188.rc2752002716@nixpkgs.nixlore.dev>
In-Reply-To: <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev> <424188.patch.9c45cbc4e1be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188#discussion_r2752002716
X-GitHub-Login: sand4rt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rustical.nix b/nixos/modules/services/networking/rustical.nix
> @@ -0,0 +1,171 @@
> [...]
> +          RestrictAddressFamilies = [
> +            "AF_INET"
> +            "AF_INET6"
> +          ];
> +        };
> +      };
> +      tmpfiles.settings.rustical."${cfg.dataDir}".d = mkIf (cfg.dataDir != "/var/lib/rustical") {
> +        inherit (cfg) user group;

When `services.rustical.dataDir` is set, it appears that `user` and `group` become required options _(i.e. `services.rustical.user` and `services.rustical.group`)_. However, adding those causes the following error:

```
The option `services.rustical.user' does not exist.
The option `services.rustical.group' does not exist.
```

whould it make sense to default `user` and `group` to? _(idk)_:

```nix
user = systemd.services.rustical.serviceConfig.User;
group = systemd.services.rustical.serviceConfig.Group;
```
