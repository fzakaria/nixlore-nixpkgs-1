From: "ionutnechita" <ionutnechita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yandex-browser: 24.7.1.1120-1 -> 24.12.1.712-1
Date: Sun, 10 Nov 2024 17:49:02 +0000
Message-ID: <351447.rc1835749438@nixpkgs.nixlore.dev>
In-Reply-To: <351447.rc1828967404@nixpkgs.nixlore.dev>
References: <351447@nixpkgs.nixlore.dev> <351447.rc1828967404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351447#discussion_r1835749438
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-ffmpeg-codecs/package.nix b/pkgs/by-name/ya/yandex-ffmpeg-codecs/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  dontStrip = true;
> +  stripDebugList = [ "." ];
> +
> +  unpackPhase = ''
> +    mkdir $TMP/ffmpeg-codecs/ $out/lib/ -p
> +    unzip -X -d $TMP/ffmpeg-codecs/ $src
> +  '';

unzip is added in nativeBuildInputs list.
but will try with new change to reduce this multiple folders.
