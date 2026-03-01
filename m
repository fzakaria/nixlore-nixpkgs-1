From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Sun, 01 Mar 2026 12:56:25 +0000
Message-ID: <384728.rc2868992259@nixpkgs.nixlore.dev>
In-Reply-To: <384728.rc2868869415@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev> <384728.rc2868869415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r2868992259
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xash3d-fwgs/package.nix b/pkgs/by-name/xa/xash3d-fwgs/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    mkdir -p $out/lib
> +  '';
> +
> +  wafInstallFlags = [ "--destdir=${placeholder "out"}/lib" ];
> +
> +  postInstall =
> +    let
> +      originalExe = if buildServer then "xash" else "xash3d";

You're right, it's better to keep the original binary name
