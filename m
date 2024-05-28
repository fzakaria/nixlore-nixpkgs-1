From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Tue, 28 May 2024 14:32:58 +0000
Message-ID: <315176.rc1617365267@nixpkgs.nixlore.dev>
In-Reply-To: <315176.rc1616635879@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev> <315176.rc1616635879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1617365267
X-GitHub-Login: Ericson2314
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

(nit) I think this would be better in the code than the commit message, as the comment describes the state of the code, not the change between the old and new states.
