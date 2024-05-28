From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Tue, 28 May 2024 06:00:08 +0000
Message-ID: <315176.rc1616635879@nixpkgs.nixlore.dev>
In-Reply-To: <315176.patch.295c645d807e@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev> <315176.patch.295c645d807e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1616635879
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/boot-install.nix b/pkgs/os-specific/bsd/freebsd/pkgs/boot-install.nix
> @@ -1,10 +1,20 @@
> [...]
> +# Wrap GNU coreutils' install
>  buildPackages.writeShellScriptBin "boot-install" (
>    freebsd-lib.install-wrapper
>    + ''
> +    fixed_args=()
> +    while [[ ''${#args[0]} > 0 ]]; do
> +      case "''${args[0]}" in
> +        -l)

Would be nice to explain in comment or commit message what -l does and why it's safe to ignore.
