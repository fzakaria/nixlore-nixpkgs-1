From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Sat, 17 May 2025 16:40:15 +0000
Message-ID: <404864.rc2094163343@nixpkgs.nixlore.dev>
In-Reply-To: <404864.rc2094086938@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.rc2094086938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2094163343
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -427,77 +426,80 @@ lib.makeOverridable (
>          # which trips the broken symlink check. So, just skip it. We'll know if it explodes.
>          dontCheckForBrokenSymlinks = true;
>  
> -        postInstall = optionalString isModular ''

My understanding is that `$dev/vmlinux` was added in 53a45825523566b8c9c5ff135e8ff75e05558d85 and that broke non-`isModular` builds because the dev output is conditional on `isModular`. 7ce1f0b8ae74fb7dbaa02bbcbe856026314b8c95 chose to fix this (IIUC, I don't see any specific discussion on the build error) by making `$dev/vmlinux` also conditional, whereas making the dev output unconditional would also work
