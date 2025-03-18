From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: use serviceConfig.ExecStart instead of script
Date: Tue, 18 Mar 2025 19:09:59 +0000
Message-ID: <390731.rc2001809453@nixpkgs.nixlore.dev>
In-Reply-To: <390731.patch.ccdfb91b4824@nixpkgs.nixlore.dev>
References: <390731@nixpkgs.nixlore.dev> <390731.patch.ccdfb91b4824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390731#discussion_r2001809453
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -202,11 +202,16 @@ in
> [...]
> +          Type = "oneshot";
> +          ExecStart = utils.escapeSystemdExecArgs [
> +            (lib.getExe cfg.package)
> +            "system"
> +            "prune"
> +            "-f"
> +            cfg.autoPrune.flags
> +          ];

```suggestion
          ] ++ cfg.autoPrune.flags;
```
