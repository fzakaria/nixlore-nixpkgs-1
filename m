From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whipser: Add rocm support flag
Date: Sat, 11 Nov 2023 05:07:52 +0000
Message-ID: <264007.rc1390132913@nixpkgs.nixlore.dev>
In-Reply-To: <264007.patch.14dc441b27d7@nixpkgs.nixlore.dev>
References: <264007@nixpkgs.nixlore.dev> <264007.patch.14dc441b27d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264007#discussion_r1390132913
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-whisper/default.nix b/pkgs/development/python-modules/openai-whisper/default.nix
> @@ -50,11 +51,13 @@ buildPythonPackage rec {
> [...]
> -  ] ++ lib.optionals (!cudaSupport) [
> +  ] ++ lib.optionals (!cudaSupport && !rocmSupport) [
>      torch
>    ] ++ lib.optionals (cudaSupport) [
>      openai-triton
>      torchWithCuda
> +  ] ++ lib.optionals (rocmSupport) ]
> +    torchWithRocm

``torchWithRocm`` is not in the arguments above, where ``torchWithCuda`` is.
Like the previous comment, I suggest doing the aforementioned instead.
