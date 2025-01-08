From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] services.mysqlBackup: add option to change compression algorithm
Date: Wed, 08 Jan 2025 22:59:38 +0000
Message-ID: <364630.rc1907955945@nixpkgs.nixlore.dev>
In-Reply-To: <364630.patch.917be2fef67d@nixpkgs.nixlore.dev>
References: <364630@nixpkgs.nixlore.dev> <364630.patch.917be2fef67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364630#discussion_r1907955945
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/mysql-backup.nix b/nixos/modules/services/backup/mysql-backup.nix
> @@ -49,6 +78,28 @@ in
> [...]
> +        description = ''
> +          Compression level to use for ${lib.concatStringsSep ", " (lib.init (lib.attrNames compressionAlgs))} or ${lib.last (lib.attrNames compressionAlgs)}.
> +          ${lib.concatStringsSep "\n" (
> +            lib.mapAttrsToList (
> +              name: algo: "  For ${name}: ${toString algo.minLevel}-${toString algo.maxLevel}"
> +            ) compressionAlgs
> +          )}
> +          (note: if compression level is also specified in gzipOptions, the gzipOptions value will be overwritten)

Needs a bit more Markdown :smile: 

![image](https://github.com/user-attachments/assets/4326dd18-d1bf-4cca-9f3f-60229ec329d1)

```suggestion
          ${lib.concatStringsSep "\n" (
            lib.mapAttrsToList (
              name: algo: "- For ${name}: ${toString algo.minLevel}-${toString algo.maxLevel}"
            ) compressionAlgs
          )}
          
          :::{.note}
          If compression level is also specified in gzipOptions, the gzipOptions value will be overwritten
          :::
```

Result:

![image](https://github.com/user-attachments/assets/d87a76fa-3be7-41ce-9ad2-0f5105a17676)
