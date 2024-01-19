From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pyload: init module
Date: Fri, 19 Jan 2024 22:38:26 +0000
Message-ID: <276547.rc1459918328@nixpkgs.nixlore.dev>
In-Reply-To: <276547.patch.70d0a6e54786@nixpkgs.nixlore.dev>
References: <276547@nixpkgs.nixlore.dev> <276547.patch.70d0a6e54786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276547#discussion_r1459918328
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pyload.nix b/nixos/modules/services/networking/pyload.nix
> @@ -0,0 +1,145 @@
> [...]
> +        PYLOAD__WEBUI__PORT = builtins.toString cfg.port;
> +      };
> +
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe cfg.package} ${lib.escapeShellArgs [
> +          "--userdir" userDir
> +          "--storagedir"  cfg.downloadDirectory
> +        ]}";

Not everyone has a good tree-sitter syntax highlighter, and hey, maybe in the future `mainProgram` may contain a space

```suggestion
        ExecStart = lib.escapeShellArgs [
          (lib.getExe cfg.package)
          "--userdir" userDir
          "--storagedir"  cfg.downloadDirectory
        ];
```
