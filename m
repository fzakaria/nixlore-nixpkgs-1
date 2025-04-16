From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cambalache: 0.90.4 -> 0.94.1
Date: Wed, 16 Apr 2025 21:35:55 +0000
Message-ID: <399271.rc2047796531@nixpkgs.nixlore.dev>
In-Reply-To: <399271.patch.7e3ae9893da1@nixpkgs.nixlore.dev>
References: <399271@nixpkgs.nixlore.dev> <399271.patch.7e3ae9893da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399271#discussion_r2047796531
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cambalache/package.nix b/pkgs/by-name/ca/cambalache/package.nix
> @@ -60,18 +72,18 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -    # https://gitlab.gnome.org/jpu/cambalache/-/blob/0.12.1/meson.build#L79-80
> -    substituteInPlace ./meson.build \
> -      --replace-fail "find_program('broadwayd', required: true)" "" \
> -      --replace-fail "find_program('gtk4-broadwayd', required: true)" ""
> +    ln -s ${casilda} subprojects/casilda
>    '';
>  
>    preFixup = ''

With casilda, broadway should no longer be needed.
