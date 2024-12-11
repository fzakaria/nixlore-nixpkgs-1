From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Wed, 11 Dec 2024 14:50:36 +0000
Message-ID: <357523.rc1880347122@nixpkgs.nixlore.dev>
In-Reply-To: <357523.rc1880267560@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev> <357523.rc1880267560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#discussion_r1880347122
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

It is no joke. `writeShellApplication` will allow you to remove some of the boilerplate, like the `set -euo pipefail` statement, and could even allow you to separate the bash part of the module into another file (so you can then use normal bash tools like the LSP or `shfmt`. It also adds a build-time check for shellcheck compliance, which is easier and more maintainable than doing it yourself every time.

[Here's an example](https://github.com/NixOS/nixpkgs/blob/d74689ac642e8e35522030e54a64d44ed2391ab9/nixos/modules/virtualisation/xen-dom0.nix#L42-L69) on how this could be achieved, and the [accompanying bash script](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/xen-boot-builder.sh). 
See also the [relevant section in the Nixpkgs Manual](https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-writeShellApplication).
