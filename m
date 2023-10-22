From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `qemu-utils`: reduce build closure size
Date: Sun, 22 Oct 2023 08:13:37 +0000
Message-ID: <262579.rc1367859662@nixpkgs.nixlore.dev>
In-Reply-To: <262579.patch.310e449b0420@nixpkgs.nixlore.dev>
References: <262579@nixpkgs.nixlore.dev> <262579.patch.310e449b0420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262579#discussion_r1367859662
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -243,10 +248,62 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +            qemu-nbd) ;;
> +            qemu-pr-helper) ;;
> +            qemu-storage-daemon) ;;
> +            qemu-kvm)
> +              if test -L $bin && ! test -e $bin; then
> +                echo "removing broken $bin symlink"
> +                echo "upstream build system should not write it, but it does, and it's not a big deal"
> +                rm $bin

This seems like a very weird thing to be doing in installCheckPhase.
