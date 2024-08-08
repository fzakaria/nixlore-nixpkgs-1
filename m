From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gawk: move gawkbug to gawkInteractive
Date: Thu, 08 Aug 2024 13:39:45 +0000
Message-ID: <314720.rc1709528220@nixpkgs.nixlore.dev>
In-Reply-To: <314720.rc1709511637@nixpkgs.nixlore.dev>
References: <314720@nixpkgs.nixlore.dev> <314720.rc1709511637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314720#discussion_r1709528220
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
> @@ -57,9 +68,14 @@ stdenv.mkDerivation rec {
> [...]
> +  postInstall = (if interactive then ''
> +    remove-references-to -t "$NIX_CC" -- "$out"/bin/gawkbug
> +    patchShebangs --host -- "$out"/bin/gawkbug
> +  '' else ''
> +    rm -- "$out"/bin/gawkbug
> +  '') + ''
> +    rm -- "$out"/bin/gawk-*
> +    ln -s -- gawk.1 "''${!outputMan}"/share/man/man1/awk.1

@SuperSandro2000, the manpage is already installed, this just creates a symlink/alias between awk.1 and gawk.1. 😅
