From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Wed, 17 Jan 2024 15:03:26 +0000
Message-ID: <276866.rc1455798410@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1453711741@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1453711741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1455798410
X-GitHub-Login: Tom-Hubrecht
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

I remove `coreutils`, and put `openssh` always.
