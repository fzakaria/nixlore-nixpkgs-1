From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Wed, 11 Dec 2024 14:11:05 +0000
Message-ID: <357523.rc1880267560@nixpkgs.nixlore.dev>
In-Reply-To: <357523.patch.63f92758b14a@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev> <357523.patch.63f92758b14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#discussion_r1880267560
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/hot-resize.nix b/nixos/modules/services/system/hot-resize.nix
> @@ -0,0 +1,140 @@
> [...]
> +        pkgs.btrfs-progs
> +      ];
> +
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = false;
> +        ExecStart = pkgs.writeShellScript "resize-fs" ''
> +          set -euo pipefail

```suggestion
        ExecStart = lib.getExe (pkgs.writeShellApplication ...)
```
Since you're already using `-euo pipefail`, might as well add shellcheck to the mix.
