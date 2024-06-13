From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 1.6.6 -> 1.6.4, build from source
Date: Thu, 13 Jun 2024 06:30:32 +0000
Message-ID: <318525.rc1637623800@nixpkgs.nixlore.dev>
In-Reply-To: <318525.patch.e7a879399b5f@nixpkgs.nixlore.dev>
References: <318525@nixpkgs.nixlore.dev> <318525.patch.e7a879399b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318525#discussion_r1637623800
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge/package.nix b/pkgs/by-name/cl/clash-verge/package.nix
> @@ -1,66 +1,114 @@
> [...]
>    '';
>  
>    postFixup = ''
> -    rm -f $out/bin/clash
> -    ln -sf ${lib.getExe clash-meta} $out/bin/${clash-meta.meta.mainProgram}
> -  '';
> +    ln -sf ${lib.getExe clash-meta} $out/bin/clash-meta
> +    # nixpkgs doesn't have clash-meta-alpha right now.

This is useless but causes confusion. I thought we should make the user know  that there is only 1 core and clash-meta-alpha is not available.
