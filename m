From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Wed, 07 May 2025 07:09:20 +0000
Message-ID: <404715.rc2076953812@nixpkgs.nixlore.dev>
In-Reply-To: <404715.rc2076317790@nixpkgs.nixlore.dev>
References: <404715@nixpkgs.nixlore.dev> <404715.rc2076317790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404715#discussion_r2076953812
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -427,77 +426,82 @@ lib.makeOverridable (
> [...]
> -          make modules_install $makeFlags "''${makeFlagsArray[@]}" \
> -            $installFlags "''${installFlagsArray[@]}"
> -          unlink $out/lib/modules/${modDirVersion}/build
> -          rm -f $out/lib/modules/${modDirVersion}/source
> +        postInstall =
> +          ''
> +            mkdir -p $vmlinux
> +            cp vmlinux $vmlinux/vmlinux

So just put it in `dev` unconditionally, you mean?
