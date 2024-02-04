From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Sun, 04 Feb 2024 11:54:02 +0000
Message-ID: <286176.rc1477295895@nixpkgs.nixlore.dev>
In-Reply-To: <286176.rc1477288963@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.rc1477288963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1477295895
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -0,0 +1,151 @@
> [...]
> +          # workdir.
> +          after = [ "sysroot.mount" ];
> +          unitConfig = {
> +            DefaultDependencies = false;
> +          };
> +          serviceConfig = {
> +            Type = "oneshot";
> +            ExecStart = "${pkgs.coreutils}/bin/mkdir -p -m 0755 ${toString upperdir} ${toString workdir}";

Should the mode `0755` be configurable with like `fileSystems.<name>.overlay.mode` or something?
