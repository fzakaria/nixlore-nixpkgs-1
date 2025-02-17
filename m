From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: 8.4.240320 -> 9.0sp1
Date: Mon, 17 Feb 2025 07:32:23 +0000
Message-ID: <382513.rc1957741016@nixpkgs.nixlore.dev>
In-Reply-To: <382513.patch.3e7b4c2888fb@nixpkgs.nixlore.dev>
References: <382513@nixpkgs.nixlore.dev> <382513.patch.3e7b4c2888fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382513#discussion_r1957741016
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
> @@ -107,31 +80,38 @@ stdenv.mkDerivation rec {
> [...]
> +    mkdir -p $out/.local/share/applications
>  
>      # IDA depends on quite some things extracted by the runfile, so first extract everything
>      # into $out/opt, then remove the unnecessary files and directories.
>      IDADIR=$out/opt
>  
> +    # Desktop
> +    HOME=$out

Maybe add a comment here that the installer doesn't honor `--prefix` in all places, thus needing to set `HOME` here.
