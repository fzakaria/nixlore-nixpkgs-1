From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Fri, 27 Feb 2026 22:40:04 +0000
Message-ID: <384728.rc2866514889@nixpkgs.nixlore.dev>
In-Reply-To: <384728.patch.49db235ed17c@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev> <384728.patch.49db235ed17c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r2866514889
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xash3d-fwgs/package.nix b/pkgs/by-name/xa/xash3d-fwgs/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/opt
> +  ''
> +  + lib.optionalString buildServer ''
> +    mv $out/lib/xash $out/bin/xash_ded-unwrapped
> +    makeWrapper $out/bin/xash_ded-unwrapped $out/bin/xash_ded \
> +      --set XASH3D_RODIR $out/opt/valve \

You don't seem to be moving anything to `opt` in this branch.
