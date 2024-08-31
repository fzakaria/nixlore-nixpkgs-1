From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-monitor-config: fix cross compilation, set strictDeps
Date: Sat, 31 Aug 2024 20:02:37 +0000
Message-ID: <338668.rc1739913327@nixpkgs.nixlore.dev>
In-Reply-To: <338668.rc1739913215@nixpkgs.nixlore.dev>
References: <338668@nixpkgs.nixlore.dev> <338668.rc1739913215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338668#discussion_r1739913327
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-monitor-config/package.nix b/pkgs/by-name/gn/gnome-monitor-config/package.nix
> @@ -19,22 +20,28 @@ stdenv.mkDerivation rec {
> [...]
> -    runHook preInstall
> -    mkdir -p $out/bin
> -    mv src/gnome-monitor-config $out/bin
> -    runHook postInstall
> +  postPatch = ''
> +    substituteInPlace src/meson.build \
> +      --replace-fail "executable('gnome-monitor-config', src" \
> +                     "executable('gnome-monitor-config', src, install : true"

Thanks!
