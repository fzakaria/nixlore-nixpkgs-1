From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yandex-browser: 24.7.1.1120-1 -> 24.12.1.712-1
Date: Tue, 05 Nov 2024 08:56:53 +0000
Message-ID: <351447.rc1828967404@nixpkgs.nixlore.dev>
In-Reply-To: <351447.patch.a44ae3632dcd@nixpkgs.nixlore.dev>
References: <351447@nixpkgs.nixlore.dev> <351447.patch.a44ae3632dcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351447#discussion_r1828967404
X-GitHub-Login: Scrumplex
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

When you add unzip to `nativeBuildInputs`, it should unpack this automatically.
