From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Wed, 07 May 2025 12:16:30 +0000
Message-ID: <404864.rc2077493366@nixpkgs.nixlore.dev>
In-Reply-To: <404864.patch.15243e2bfa2a@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.patch.15243e2bfa2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2077493366
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -427,77 +426,80 @@ lib.makeOverridable (
> [...]
> -          make modules_install $makeFlags "''${makeFlagsArray[@]}" \
> -            $installFlags "''${installFlagsArray[@]}"
> -          unlink $out/lib/modules/${modDirVersion}/build
> -          rm -f $out/lib/modules/${modDirVersion}/source
> +        postInstall =
> +          ''
> +            mkdir -p $dev
> +            cp vmlinux $dev/vmlinux

```suggestion
            cp vmlinux $dev/
```

Saves one unnecessary change and rebuild on linux when `isModular`
