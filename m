From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Tue, 16 Jan 2024 16:57:37 +0000
Message-ID: <276866.rc1453711741@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1453711741
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,378 @@
> [...]
> +          r:
> +          let
> +            repo = builtins.replaceStrings [ "/" ] [ "_" ] (
> +              if builtins.isString r then r else "ssh-${r.server}-${r.path}"
> +            );
> +          in
> +          nameValuePair "bupstash-${name}-${repo}" {
> +            path = [ pkgs.coreutils ] ++ (optional (builtins.isAttrs r) pkgs.openssh);

I think the cost of always providing openssh is negligible, since the host system in most cases also runs `sshd.service`.

What is the case for `coreutils` here and in the hooks? And why not `utillinux`? Or why not configurable, or why anything at all, when interpolation would be sufficient?
