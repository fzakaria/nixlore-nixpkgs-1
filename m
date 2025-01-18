From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clac: 0.3.3-unstable-2021-09-06 -> 0.3.4
Date: Sat, 18 Jan 2025 14:22:23 +0000
Message-ID: <374581.rc1921077331@nixpkgs.nixlore.dev>
In-Reply-To: <374581.rc1921070499@nixpkgs.nixlore.dev>
References: <374581@nixpkgs.nixlore.dev> <374581.rc1921070499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374581#discussion_r1921077331
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clac/package.nix b/pkgs/by-name/cl/clac/package.nix
> @@ -2,32 +2,39 @@
> [...]
> -    mkdir -p "$out/share/doc/clac"
> -    cp README* LICENSE "$out/share/doc/clac"
> +    mkdir -p $out/share/doc/clac
> +    cp README* LICENSE $out/share/doc/clac
>    '';
>  
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script { };

Yes, but manual updates would fail with `nix-shell maintainers/scripts/update.nix --argstr package clac`. I prefer keeping this but if you have a good reason I can remove it.
