From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] font-{alias,util}, gccmakedep, libp{ciacces,threadstub}s: refactor and migrate to pkgs/by-name from xorg namespace
Date: Fri, 11 Apr 2025 08:08:19 +0000
Message-ID: <369520.rc2039029744@nixpkgs.nixlore.dev>
In-Reply-To: <369520.patch.5d15a3d718c9@nixpkgs.nixlore.dev>
References: <369520@nixpkgs.nixlore.dev> <369520.patch.5d15a3d718c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369520#discussion_r2039029744
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/font-alias/package.nix b/pkgs/by-name/fo/font-alias/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  passthru = {
> +    updateScript = writeScript "update-${finalAttrs.pname}" ''
> +      #!/usr/bin/env nix-shell
> +      #!nix-shell -i bash -p common-updater-scripts
> +
> +      version="$(list-directory-versions --pname ${finalAttrs.pname} \
> +        --url https://xorg.freedesktop.org/releases/individual/font/ \
> +        | sort | tail -n1)"

Is plain `sort` right, or do we want `sort -V`?
