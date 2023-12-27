From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Wed, 27 Dec 2023 08:40:09 +0000
Message-ID: <272865.rc1436847468@nixpkgs.nixlore.dev>
In-Reply-To: <272865.patch.e6eb5882fdda@nixpkgs.nixlore.dev>
References: <272865@nixpkgs.nixlore.dev> <272865.patch.e6eb5882fdda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272865#discussion_r1436847468
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -324,16 +446,26 @@ in {
> [...]
>  
> +
> +      tls = mkOption {
> +        type = types.submodule (tlsOptions "services.bacula-fd");
> +        default = { };
> +        description = mdDoc ''
> +          TLS Options for the File Daemon.
> +          Important notice the Backup won't get encrypted.

```suggestion
          Important notice: The Backup won't get encrypted.
```
