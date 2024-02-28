From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Wed, 28 Feb 2024 23:02:35 +0000
Message-ID: <292025.rc1506778515@nixpkgs.nixlore.dev>
In-Reply-To: <292025.patch.2af073f71605@nixpkgs.nixlore.dev>
References: <292025@nixpkgs.nixlore.dev> <292025.patch.2af073f71605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292025#discussion_r1506778515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -4,11 +4,36 @@
> [...]
>    libDir = "/var/lib/bacula";
>  
> +  yes_no = bool: if bool then "yes" else "no";
> +  tls_conf = tls_cfg: optionalString tls_cfg.enable (
> +    concatStringsSep
> +      "\n"
> +      (
> +      [''TLS Enable = yes;'']

```suggestion
      ["TLS Enable = yes;"]
```
