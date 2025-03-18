From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: use serviceConfig.ExecStart instead of script
Date: Tue, 18 Mar 2025 19:18:47 +0000
Message-ID: <390681.rc2001826973@nixpkgs.nixlore.dev>
In-Reply-To: <390681.patch.ef2bde5a13a0@nixpkgs.nixlore.dev>
References: <390681@nixpkgs.nixlore.dev> <390681.patch.ef2bde5a13a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390681#discussion_r2001826973
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -271,11 +271,16 @@ in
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
