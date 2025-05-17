From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/stage-2-init: support nosuid/nodev mount options for /nix/store
Date: Sat, 17 May 2025 20:36:46 +0000
Message-ID: <406184.rc2094204743@nixpkgs.nixlore.dev>
In-Reply-To: <406184.patch.aa3e5a273888@nixpkgs.nixlore.dev>
References: <406184@nixpkgs.nixlore.dev> <406184.patch.aa3e5a273888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406184#discussion_r2094204743
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
> @@ -51,14 +61,21 @@ in
> [...]
> +      nixStoreMountOpts = mkOption {
> +        type = types.listOf types.nonEmptyStr;
> +        default = [
> +          "ro"
> +          "nodev"
> +          "nosuid"
> +        ];
> +        apply = opts: lib.concatStringsSep " " (map lib.escapeShellArg opts);

Use of apply is generally discouraged because of its awkward semantics. Can you just do this at the usage site?
