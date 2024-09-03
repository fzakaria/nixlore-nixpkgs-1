From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Tue, 03 Sep 2024 16:02:55 +0000
Message-ID: <336983.rc1742321636@nixpkgs.nixlore.dev>
In-Reply-To: <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.patch.d0213a75e0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1742321636
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dm-verity.nix b/nixos/tests/dm-verity.nix
> @@ -0,0 +1,239 @@
> [...]
> +                "initrd-fs.target"
> +                "initrd-switch-root.target"
> +                "default.target"
> +              ];
> +              before = [ "initrd-fs.target" ];
> +              after = [ "systemd-tmpfiles-setup.service" ];
> +              unitConfig.RequiresMountsFor = "/sysroot/nix/store";
> +              unitConfig.DefaultDependencies = false;

Not that it matters for this test, but see https://github.com/NixOS/nixpkgs/pull/271326 for some discussion around `unitConfig.DefaultDependencies = false` and shutdown.
