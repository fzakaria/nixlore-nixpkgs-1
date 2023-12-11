From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add niceness options to restic
Date: Mon, 11 Dec 2023 20:36:59 +0000
Message-ID: <272610.rc1423098140@nixpkgs.nixlore.dev>
In-Reply-To: <272610.rc1418546260@nixpkgs.nixlore.dev>
References: <272610@nixpkgs.nixlore.dev> <272610.rc1418546260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272610#discussion_r1423098140
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -256,6 +256,24 @@ in
>              having to manually specify most options.
>            '';
>          };
> +
> +        niceness = mkOption {
> +          description = lib.mdDoc "Niceness for instances of restic. Also applies to remote ones connecting via ssh when positive. Only used for `restic backup`, `restic forget` and `restic check` commands.";
> +          type = types.ints.between (-20) 19;
> +          default = 10;

np, it's pretty new to me so I wanted to make sure.
