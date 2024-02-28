From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Wed, 28 Feb 2024 22:59:04 +0000
Message-ID: <292025.rc1506776079@nixpkgs.nixlore.dev>
In-Reply-To: <292025.patch.2af073f71605@nixpkgs.nixlore.dev>
References: <292025@nixpkgs.nixlore.dev> <292025.patch.2af073f71605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292025#discussion_r1506776079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -324,16 +447,26 @@ in {
> [...]
>  
> +
> +      tls = mkOption {
> +        type = types.submodule (tlsOptions "services.bacula-fd");
> +        default = { };
> +        description = mdDoc ''
> +          TLS Options for the File Daemon.
> +          Important notice: The Backup won't get encrypted.

```suggestion
          Important notice: The backup won't be encrypted!
```
