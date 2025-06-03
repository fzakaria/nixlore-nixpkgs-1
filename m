From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koodo-reader: 1.7.4 -> 2.0.9
Date: Tue, 03 Jun 2025 17:35:45 +0000
Message-ID: <395560.rc2124501545@nixpkgs.nixlore.dev>
In-Reply-To: <395560.rc2123673594@nixpkgs.nixlore.dev>
References: <395560@nixpkgs.nixlore.dev> <395560.rc2123673594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395560#discussion_r2124501545
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koodo-reader/package.nix b/pkgs/by-name/ko/koodo-reader/package.nix
> @@ -51,6 +58,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    node node_modules/cpu-features/buildcheck.js > node_modules/cpu-features/buildcheck.gypi
> +
> +    export npm_config_nodedir=${electron.headers}
> +    yarn --offline postinstall # fixup nan headers to work with electron and rebuild native libs
> +
>      yarn --offline run electron-builder --dir \
>        -c.electronDist=electron-dist \
>        -c.electronVersion=${electron.version}

Could you send what it shows in the logs?
