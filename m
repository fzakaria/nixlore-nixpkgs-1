From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Wed, 28 Feb 2024 22:58:42 +0000
Message-ID: <292025.rc1506775859@nixpkgs.nixlore.dev>
In-Reply-To: <292025.patch.2af073f71605@nixpkgs.nixlore.dev>
References: <292025@nixpkgs.nixlore.dev> <292025.patch.2af073f71605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292025#discussion_r1506775859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -420,21 +553,29 @@ in {
> [...]
>          '';
>        };
> +      tls = mkOption {
> +        type = types.submodule (tlsOptions "services.bacula-sd");
> +        default = { };
> +        description = mdDoc ''
> +          TLS Options for the Storage Daemon.
> +          Important notice the Backup won't get encrypted.

```suggestion
          Important notice: The backup won't be encrypted!
```
