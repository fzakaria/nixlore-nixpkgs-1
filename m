From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/common-config: enable a whole bunch of stuff
Date: Mon, 18 Mar 2024 17:51:51 +0000
Message-ID: <296867.rc1529009003@nixpkgs.nixlore.dev>
In-Reply-To: <296867.patch.f6dc8ef448e5@nixpkgs.nixlore.dev>
References: <296867@nixpkgs.nixlore.dev> <296867.patch.f6dc8ef448e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296867#discussion_r1529009003
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -791,6 +901,10 @@ let
>        # Unconditionally enabled, because it is required for CRIU and
>        # it provides the kcmp() system call that Mesa depends on.
>        CHECKPOINT_RESTORE  = yes;
> +
> +      # Allows soft-dirty tracking on pages, used by CRIU.
> +      # See https://docs.kernel.org/admin-guide/mm/soft-dirty.html
> +      MEM_SOFT_DIRTY = mkIf (!stdenv.isx86_32) yes;

If this does what I think it does, then YES PLEASE.
