From: "davidkna" <davidkna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: fix darwin build & add file for metal
Date: Fri, 05 Jan 2024 08:59:07 +0000
Message-ID: <278694.rc1442635767@nixpkgs.nixlore.dev>
In-Reply-To: <278694.rc1442571617@nixpkgs.nixlore.dev>
References: <278694@nixpkgs.nixlore.dev> <278694.rc1442571617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278694#discussion_r1442635767
X-GitHub-Login: davidkna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
> @@ -51,6 +52,16 @@ stdenv.mkDerivation rec {
>      wrapProgram $out/bin/whisper-cpp-download-ggml-model \
>        --prefix PATH : ${lib.makeBinPath [wget]}
>  
> +    ${lib.optionalString stdenv.isDarwin ''
> +      mkdir -p $out/share/whisper-cpp
> +      cp ./ggml-metal.metal $out/share/whisper-cpp/ggml-metal.metal

Changed!
