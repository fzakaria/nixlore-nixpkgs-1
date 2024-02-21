From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lxc-container: link to prepare-root when boot.initrd.systemd.enable is on
Date: Wed, 21 Feb 2024 13:30:21 +0000
Message-ID: <290288.rc1497553900@nixpkgs.nixlore.dev>
In-Reply-To: <290288.patch.c607e70f7053@nixpkgs.nixlore.dev>
References: <290288@nixpkgs.nixlore.dev> <290288.patch.c607e70f7053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290288#discussion_r1497553900
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/incus/default.nix b/nixos/tests/incus/default.nix
> @@ -5,7 +5,11 @@
>    handleTestOn,
>  }:
>  {
> -  container = import ./container.nix { inherit system pkgs; };
> +  container-old-init = import ./container.nix { inherit system pkgs; };

Can we keep this as `container` to make it easy to remember?
