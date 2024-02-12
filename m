From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localai: init at 2.8.0
Date: Mon, 12 Feb 2024 22:22:29 +0000
Message-ID: <288269.rc1486860479@nixpkgs.nixlore.dev>
In-Reply-To: <288269.rc1486842421@nixpkgs.nixlore.dev>
References: <288269@nixpkgs.nixlore.dev> <288269.rc1486842421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288269#discussion_r1486860479
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localai/package.nix b/pkgs/by-name/lo/localai/package.nix
> @@ -0,0 +1,245 @@
> [...]
> +      -e 's;lib/libncnn;lib64/libncnn;g'
> +  '';
> +
> +  GO_TAGS = lib.optional enableTinydream "tinydream"
> +    ++ lib.optional enableTts "tts"
> +    ++ lib.optional enableStablediffusion "stablediffusion";
> +in
> +(buildGoModule.override { stdenv = gcc13Stdenv; }) rec {

Yes, gcc13Stdenv can be removed
