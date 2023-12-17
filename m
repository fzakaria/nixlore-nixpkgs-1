From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 6.6.2 -> 6.6.3
Date: Sun, 17 Dec 2023 21:16:39 +0000
Message-ID: <274497.rc1429275829@nixpkgs.nixlore.dev>
In-Reply-To: <274497.patch.a831eddcacc7@nixpkgs.nixlore.dev>
References: <274497@nixpkgs.nixlore.dev> <274497.patch.a831eddcacc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274497#discussion_r1429275829
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/btrfs-progs/default.nix b/pkgs/tools/filesystems/btrfs-progs/default.nix
> @@ -9,17 +9,20 @@
> [...]
> +    hash = "sha256-9BzlP2Zz/1Ue5KP+fclgHloN3mttCRd9H6ticYq8bZo=";
>    };
>  
>    nativeBuildInputs = [
>      pkg-config
>    ] ++ [
> -    sphinx
> +    (python3.withPackages (ps: with ps; [

this doesn't work for cross compilation (`nix build '.#pkgsCross.aarch64-multiplatform.btrfs-progs'`):
```
sphinx-build: cannot execute binary file: Exec format error
```

using `buildPackages.python3` in place of `python3` here fixes it.
