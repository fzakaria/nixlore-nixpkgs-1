From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libguestfs: move to by-name, 1.50.1 -> 1.54.0
Date: Thu, 17 Oct 2024 18:46:13 +0000
Message-ID: <349339.rc1805264026@nixpkgs.nixlore.dev>
In-Reply-To: <349339.patch.7def24d66eb8@nixpkgs.nixlore.dev>
References: <349339@nixpkgs.nixlore.dev> <349339.patch.7def24d66eb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349339#discussion_r1805264026
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs-with-appliance/package.nix b/pkgs/by-name/li/libguestfs-with-appliance/package.nix
> @@ -1,3 +1,12 @@
> [...]
> +  libguestfs,
> +  libguestfs-appliance,
> +}:
>  
> -libguestfs.override { appliance = libguestfs-appliance; }
> +# https://github.com/NixOS/nixpkgs/issues/280881
> +lib.warnIf (builtins.compareVersions libguestfs.version libguestfs-appliance.version > 0)
> +  "libguestfs and libguestfs-appliance versions are out of sync, runtime errors may occur!"

I think this check and warning message should be clarified a bit. Is it enough that one component is at least as new as the other, or should they have exactly the same version?
