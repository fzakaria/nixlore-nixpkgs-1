From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacsPackages.copilot: bump and fix
Date: Thu, 02 Jan 2025 19:27:51 +0000
Message-ID: <370235.rc1901194397@nixpkgs.nixlore.dev>
In-Reply-To: <370235.rc1901114159@nixpkgs.nixlore.dev>
References: <370235@nixpkgs.nixlore.dev> <370235.rc1901114159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370235#discussion_r1901194397
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/package.nix
> @@ -9,6 +9,20 @@
>    melpaBuild,
>    copilot-node-server,
>  }:
> +let
> +  # The Emacs package isn't compatible with the latest
> +  # copilot-node-server so we have to set a specific revision
> +  # https://github.com/copilot-emacs/copilot.el/issues/344
> +  specific-copilot-node-server = copilot-node-server.overrideAttrs (old: rec {

The word "specific" was bothering me as well but I couldn't find a good replacement. Thank you
