From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whisper-cpp: Add CUDA support
Date: Thu, 18 Jan 2024 10:50:55 +0000
Message-ID: <281329.rc1457267315@nixpkgs.nixlore.dev>
In-Reply-To: <281329.rc1455169030@nixpkgs.nixlore.dev>
References: <281329@nixpkgs.nixlore.dev> <281329.rc1455169030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281329#discussion_r1457267315
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/openai-whisper-cpp/default.nix b/pkgs/tools/audio/openai-whisper-cpp/default.nix
> @@ -28,13 +38,49 @@ stdenv.mkDerivation rec {
> [...]
> +    ]);
> +
> +  postPatch = let
> +    oldStr = "-lcuda ";
> +    newStr = "-lcuda -L${cudaPackages.cuda_cudart.lib}/lib/stubs ";
> +  in lib.optionalString cudaSupport ''
> +    substituteInPlace Makefile \
> +      --replace '${oldStr}' '${newStr}'

Thanks for your advice!
