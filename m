From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-scripts: init at ${linuxHeaders.version}
Date: Wed, 03 Apr 2024 15:15:47 +0000
Message-ID: <301260.rc1549954518@nixpkgs.nixlore.dev>
In-Reply-To: <301260.r1977158602@nixpkgs.nixlore.dev>
References: <301260@nixpkgs.nixlore.dev> <301260.r1977158602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301260#discussion_r1549954518
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extract-vmlinux/package.nix b/pkgs/by-name/ex/extract-vmlinux/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    mainProgram = "extract-vmlinux";
> +  };
> +} ''
> +  set -euo pipefail
> +
> +  mkdir -p $out/bin
> +
> +  tar xf ${linux_latest.src} # untar the .tar.xz file

unpackFile?  Or you could use `mkDerivation` and then just inherit the kernel source.
